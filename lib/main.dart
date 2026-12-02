import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'auth_screens.dart';
import 'core.dart';
import 'device_notif.dart';
import 'firebase_options.dart';
import 'guard_screens.dart';
import 'splash_screen.dart';
import 'student_screens.dart';
import 'unesa_logo.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await DeviceNotif.init();

  await settings.load();
  await UnesaLogoCache.ensureLoaded();

  await store.restoreSession();
  if (store.isLoggedIn) {
    await store.load();
  }

  if (!kIsWeb) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.transparent,
      ),
    );
  }

  runApp(const CampusFindApp());
}

TextTheme _buildCleanTextTheme(Brightness brightness) {
  final isDarkMode = brightness == Brightness.dark;
  final primaryText =
  isDarkMode ? const Color(0xFFF8FAFC) : const Color(0xFF1E293B);
  final secondaryText =
  isDarkMode ? const Color(0xFF94A3B8) : const Color(0xFF64748B);

  return TextTheme(
    headlineLarge: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      color: primaryText,
      height: 1.25,
    ),
    headlineMedium: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w700,
      color: primaryText,
      height: 1.3,
    ),
    titleLarge: TextStyle(
      fontSize: 17,
      fontWeight: FontWeight.w600,
      color: primaryText,
    ),
    titleMedium: TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w600,
      color: primaryText,
    ),
    titleSmall: TextStyle(
      fontSize: 13.5,
      fontWeight: FontWeight.w500,
      color: primaryText,
    ),
    bodyLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: primaryText,
      height: 1.4,
    ),
    bodyMedium: TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w400,
      color: secondaryText,
      height: 1.4,
    ),
    bodySmall: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      color: secondaryText,
      height: 1.35,
    ),
    labelLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: primaryText,
    ),
    labelMedium: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      color: secondaryText,
    ),
    labelSmall: TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w400,
      color: secondaryText,
    ),
  );
}

class CampusFindApp extends StatelessWidget {
  const CampusFindApp({super.key});

  @override
  Widget build(BuildContext context) {
    final Widget initialTarget = store.isLoggedIn
        ? (store.guard ? const GuardShell() : const StudentShell())
        : const ChooseLoginScreen();

    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) {
        final bool dark = settings.mode == ThemeMode.dark;

        return MaterialApp(
          title: 'CampusFind UNESA',
          debugShowCheckedModeBanner: false,
          themeMode: settings.mode,
          theme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.light,
            textTheme: _buildCleanTextTheme(Brightness.light),
            colorScheme: ColorScheme.fromSeed(
              seedColor: kToska,
              primary: kToska,
              secondary: kNavyPrimary,
              surface: Colors.white,
              brightness: Brightness.light,
            ),
            scaffoldBackgroundColor: const Color(0xFFF8FAFC),
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.white,
              foregroundColor: kNavyPrimary,
              elevation: 0,
              scrolledUnderElevation: 0.5,
              surfaceTintColor: Colors.transparent,
              centerTitle: false,
              titleTextStyle: TextStyle(
                color: kNavyPrimary,
                fontSize: 16.5,
                fontWeight: FontWeight.w600,
              ),
            ),
            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: Colors.white,
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: kToska, width: 1.5),
              ),
            ),
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,
            textTheme: _buildCleanTextTheme(Brightness.dark),
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF22B8CF),
              primary: const Color(0xFF22B8CF),
              secondary: const Color(0xFF60A5FA),
              surface: const Color(0xFF111827),
              brightness: Brightness.dark,
            ),
            scaffoldBackgroundColor: const Color(0xFF0B1120),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF0F172A),
              foregroundColor: Colors.white,
              elevation: 0,
              scrolledUnderElevation: 0.5,
              surfaceTintColor: Colors.transparent,
              centerTitle: false,
              titleTextStyle: TextStyle(
                color: Colors.white,
                fontSize: 16.5,
                fontWeight: FontWeight.w600,
              ),
            ),
            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: const Color(0xFF111827),
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFF1E293B)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFF1E293B)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide:
                const BorderSide(color: Color(0xFF22B8CF), width: 1.5),
              ),
            ),
          ),
          builder: (context, child) {
            final mq = MediaQuery.of(context);
            return MediaQuery(
              data: mq.copyWith(
                textScaler: TextScaler.linear(settings.fontScale),
              ),
              child: AnnotatedRegion<SystemUiOverlayStyle>(
                value: SystemUiOverlayStyle(
                  statusBarColor: Colors.transparent,
                  statusBarIconBrightness:
                  dark ? Brightness.light : Brightness.dark,
                  systemNavigationBarColor:
                  dark ? const Color(0xFF0B1120) : Colors.white,
                  systemNavigationBarIconBrightness:
                  dark ? Brightness.light : Brightness.dark,
                ),
                child: SafeArea(
                  top: false,
                  left: true,
                  right: true,
                  bottom: mq.viewPadding.bottom > 0,
                  child: ColoredBox(
                    color: dark
                        ? const Color(0xFF0B1120)
                        : const Color(0xFFF8FAFC),
                    child: child ?? const SizedBox.shrink(),
                  ),
                ),
              ),
            );
          },
          home: CampusSplashScreen(
            nextScreen: initialTarget,
            autoRedirect: store.isLoggedIn,
          ),
        );
      },
    );
  }
}