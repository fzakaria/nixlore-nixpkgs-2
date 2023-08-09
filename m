From: "demsking" <demsking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed to start Flutter renderer: No available configurations for the given pixel format
Date: Wed, 09 Aug 2023 07:17:28 +0000
Message-ID: <248097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248097
X-GitHub-Login: demsking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After creating a Flutter application using `flutter create test_app`, I am encountering an issue when trying to run the application on a Linux environment. The build process completes without errors, but when I attempt to execute the application, I'm presented with a blank white window.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a new Flutter application using `flutter create test_app`.
2. Build the application using `flutter build linux`.
3. Attempt to run the application.

### Expected behavior
I expected the Flutter application to run and display its content properly without any blank white windows.

### Screenshots

```console
[user@system:~]$ flutter run --device-id linux --hot --debug
Launching lib/main.dart on Linux in debug mode...
Building Linux application...                                   

(test_app:994249): Gtk-WARNING **: 08:24:02.827: Locale not supported by C library.
        Using the fallback 'C' locale.

** (test_app:994249): WARNING **: 08:24:02.927: Failed to start Flutter renderer: No available configurations for the given pixel format
```
**flutter doctor**

```console
[user@system:~]$ flutter doctor -v
[✓] Flutter (Channel stable, 3.10.0, on KDE neon 5.27 5.19.0-50-generic, locale en_GB.UTF-8)
    • Flutter version 3.10.0 on channel stable at /nix/store/hiv01fa79zv9l0d11wamybvcy1spkh1p-flutter-3.10.0-unwrapped
    • Upstream repository git@github.com:flutter/flutter.git
    • Framework revision 84a1e904f4 (3 months ago), 2023-05-09 07:41:44 -0700
    • Engine revision d44b5a94c9
    • Dart version 3.0.0
    • DevTools version 2.23.1

[!] Android toolchain - develop for Android devices (Android SDK version 30.0.3)
    • Android SDK at /nix/store/g77m6fyxiy5lp4y32pjkxmk8vcivjv6y-androidsdk/libexec/android-sdk
    • Platform android-31, build-tools 30.0.3
    • ANDROID_SDK_ROOT = /nix/store/g77m6fyxiy5lp4y32pjkxmk8vcivjv6y-androidsdk/libexec/android-sdk
    • Java binary at: /nix/store/93yiy362lv5nr7mjy9xq2z0q40sgl0s0-openjdk-11.0.18+10/lib/openjdk/bin/java
    • Java version OpenJDK Runtime Environment (build 11.0.18+0-adhoc..source)
    ! Some Android licenses not accepted. To resolve this, run: flutter doctor --android-licenses

[✓] Chrome - develop for the web
    • CHROME_EXECUTABLE = /nix/store/i9phijagi620vjdxscjwscw90g5hvka5-chromium-113.0.5672.126/bin/chromium

[✓] Linux toolchain - develop for Linux desktop
    • clang version 11.1.0
    • cmake version 3.25.3
    • ninja version 1.11.1
    • pkg-config version 0.29.2

[!] Android Studio (not installed)
    • Android Studio not found; download from https://developer.android.com/studio/index.html
      (or visit https://flutter.dev/docs/get-started/install/linux#android-setup for detailed instructions).

[✓] VS Code (version 1.81.0)
    • VS Code at /usr/share/code
    • Flutter extension version 3.70.0

[✓] Connected device (2 available)
    • Linux (desktop) • linux  • linux-x64      • KDE neon 5.27 5.19.0-50-generic
    • Chrome (web)    • chrome • web-javascript • Chromium 113.0.5672.126

[✓] Network resources
    • All expected network resources are available.

! Doctor found issues in 2 categories.
```

My `flake.nix` file inspired by https://nixos.wiki/wiki/Flutter:

```nix
{
  description = "Test App";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/23.05";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config = {
            android_sdk.accept_license = true;
            allowUnfree = true;
          };
        };
        buildToolsVersion = "30.0.3";
        androidComposition = pkgs.androidenv.composeAndroidPackages {
          buildToolsVersions = [ buildToolsVersion "28.0.3" ];
          platformVersions = [ "31" "28" ];
          abiVersions = [ "armeabi-v7a" "arm64-v8a" ];
        };
        androidSdk = androidComposition.androidsdk;
      in
      {
        devShell =
          with pkgs; mkShell rec {
            buildInputs = [
              gtk3
              flutter
              androidSdk
              jdk11
              cmake
              ninja
              clangStdenv
              chromium
              libsForQt5.kde-gtk-config
            ];
            shellHook = ''
              # Flutter
              export LD_LIBRARY_PATH=${gtk3}/lib:$LD_LIBRARY_PATH
              export LD_LIBRARY_PATH=${libsForQt5.kde-gtk-config}/lib/gtk-3.0/modules:$LD_LIBRARY_PATH

              flutter --disable-telemetry > /dev/null
              dart --disable-analytics > /dev/null
            '';
            ANDROID_SDK_ROOT = "${androidSdk}/libexec/android-sdk";
            CHROME_EXECUTABLE = "${chromium}/bin/chromium";
            FLUTTER_SDK_PATH = "${flutter}";
          };
      });
}
```

### Additional context

This issue occurs specifically when I install Flutter using Nix. However, when I use Snap to install Flutter, the application runs correctly.

I found a related issue #36759 on the Flutter GitHub repository, but there haven't been any responses or solutions provided yet.

### Notify maintainers

@colinramsay Please could you have a look?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/sr8iirgqnzi8z88lzdy22cm0c28vxjif-nix-info
copying path '/nix/store/sr8iirgqnzi8z88lzdy22cm0c28vxjif-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.0-50-generic, KDE neon, 5.27, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - nixpkgs: `/nix/store/qx67jipw01zps1rqgmmpl7as1irff275-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248097
