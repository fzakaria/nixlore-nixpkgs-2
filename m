From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Flutter: 2.10.1->3.0.4
Date: Fri, 24 Jun 2022 13:31:44 +0000
Message-ID: <173200.c1165579150@nixpkgs.nixlore.dev>
In-Reply-To: <173200@nixpkgs.nixlore.dev>
References: <173200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173200#issuecomment-1165579150
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you know what, I think the patch by @uninsane is fine.
flutter and dart had some more releases in the mean time, so I updated the expression again...
I now run into another issue though which seems to be the same as https://github.com/NixOS/nixpkgs/issues/167735
```
[nix-shell:~/Documents/projects/nixpkgs/test]$ flutter doctor -v
[  +37 ms] executing: uname -m
[  +20 ms] Exit code 0 from: uname -m
[        ] x86_64
[   +3 ms] executing: [/nix/store/madyzlqpcr1rkr98sbs1szjkm8dfp1x9-flutter-3.0.3-unwrapped/] git -c log.showSignature=false --git-dir .git log -n 1 --pretty=format:%H
[   +4 ms] Exit code 0 from: git -c log.showSignature=false --git-dir .git log -n 1 --pretty=format:%H
[        ] 676cefaaff197f27424942307668886253e1ec35
[        ] executing: [/nix/store/madyzlqpcr1rkr98sbs1szjkm8dfp1x9-flutter-3.0.3-unwrapped/] git --git-dir .git tag --points-at 676cefaaff197f27424942307668886253e1ec35
[   +9 ms] Exit code 0 from: git --git-dir .git tag --points-at 676cefaaff197f27424942307668886253e1ec35
[        ] 3.0.3
[   +5 ms] executing: [/nix/store/madyzlqpcr1rkr98sbs1szjkm8dfp1x9-flutter-3.0.3-unwrapped/] git --git-dir .git rev-parse --abbrev-ref --symbolic @{u}
[   +4 ms] Exit code 0 from: git --git-dir .git rev-parse --abbrev-ref --symbolic @{u}
[        ] origin/stable
[        ] executing: [/nix/store/madyzlqpcr1rkr98sbs1szjkm8dfp1x9-flutter-3.0.3-unwrapped/] git --git-dir .git ls-remote --get-url origin
[   +3 ms] Exit code 0 from: git --git-dir .git ls-remote --get-url origin
[        ] git@github.com:flutter/flutter.git
[  +31 ms] executing: [/nix/store/madyzlqpcr1rkr98sbs1szjkm8dfp1x9-flutter-3.0.3-unwrapped/] git --git-dir .git rev-parse --abbrev-ref HEAD
[   +4 ms] Exit code 0 from: git --git-dir .git rev-parse --abbrev-ref HEAD
[        ] stable
[  +28 ms] Artifact Instance of 'AndroidGenSnapshotArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'AndroidInternalBuildArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'IOSEngineArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'FlutterWebSdk' is not required, skipping update.
[   +1 ms] Artifact Instance of 'WindowsEngineArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'WindowsUwpEngineArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'MacOSEngineArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'LinuxEngineArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'LinuxFuchsiaSDKArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'MacOSFuchsiaSDKArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'FlutterRunnerSDKArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'FlutterRunnerDebugSymbols' is not required, skipping update.
[  +24 ms] Artifact Instance of 'MaterialFonts' is not required, skipping update.
[        ] Artifact Instance of 'GradleWrapper' is not required, skipping update.
[        ] Artifact Instance of 'AndroidGenSnapshotArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'AndroidInternalBuildArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'IOSEngineArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'FlutterWebSdk' is not required, skipping update.
[        ] Artifact Instance of 'FlutterSdk' is not required, skipping update.
[        ] Artifact Instance of 'WindowsEngineArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'WindowsUwpEngineArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'MacOSEngineArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'LinuxEngineArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'LinuxFuchsiaSDKArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'MacOSFuchsiaSDKArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'FlutterRunnerSDKArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'FlutterRunnerDebugSymbols' is not required, skipping update.
[        ] Artifact Instance of 'IosUsbArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'IosUsbArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'IosUsbArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'IosUsbArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'IosUsbArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'FontSubsetArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'PubDependencies' is not required, skipping update.
[  +35 ms] executing: [/nix/store/madyzlqpcr1rkr98sbs1szjkm8dfp1x9-flutter-3.0.3-unwrapped/] git --git-dir .git rev-parse --abbrev-ref HEAD
[   +5 ms] Exit code 0 from: git --git-dir .git rev-parse --abbrev-ref HEAD
[        ] stable
[        ] Skipping request to fetchTags - on well known channel stable.
[        ] executing: [/nix/store/madyzlqpcr1rkr98sbs1szjkm8dfp1x9-flutter-3.0.3-unwrapped/] git --git-dir .git tag --points-at HEAD
[   +8 ms] Exit code 0 from: git --git-dir .git tag --points-at HEAD
[        ] 3.0.3
[   +5 ms] executing: /nix/store/7h2cj0pmlh4mmf260nsqrrfqgc6vbdvi-android-studio-stable-2021.1.1.21-unwrapped/jre/bin/java -version
[  +86 ms] Exit code 0 from: /nix/store/7h2cj0pmlh4mmf260nsqrrfqgc6vbdvi-android-studio-stable-2021.1.1.21-unwrapped/jre/bin/java -version
[        ] openjdk version "11.0.11" 2021-04-20
           OpenJDK Runtime Environment (build 11.0.11+0-b60-7590822)
           OpenJDK 64-Bit Server VM (build 11.0.11+0-b60-7590822, mixed mode)
[   +9 ms] executing: /nix/store/7h2cj0pmlh4mmf260nsqrrfqgc6vbdvi-android-studio-stable-2021.1.1.21-unwrapped/jre/bin/java -version
[  +78 ms] Exit code 0 from: /nix/store/7h2cj0pmlh4mmf260nsqrrfqgc6vbdvi-android-studio-stable-2021.1.1.21-unwrapped/jre/bin/java -version
[        ] openjdk version "11.0.11" 2021-04-20
           OpenJDK Runtime Environment (build 11.0.11+0-b60-7590822)
           OpenJDK 64-Bit Server VM (build 11.0.11+0-b60-7590822, mixed mode)
[   +9 ms] executing: [/nix/store/madyzlqpcr1rkr98sbs1szjkm8dfp1x9-flutter-3.0.3-unwrapped/] git -c log.showSignature=false --git-dir .git log -n 1 --pretty=format:%ar
[   +5 ms] Exit code 0 from: git -c log.showSignature=false --git-dir .git log -n 1 --pretty=format:%ar
[        ] 2 days ago
[  +89 ms] executing: /nix/store/k12ncgasy9zglj2hg723sn18bcn9amzw-androidsdk/libexec/android-sdk/platform-tools/adb devices -l
[  +19 ms] [✓] Flutter (Channel stable, 3.0.3, on NixOS 22.11 (Raccoon) 5.15.46, locale en_GB.utf8)
[        ]     • Flutter version 3.0.3 at /nix/store/madyzlqpcr1rkr98sbs1szjkm8dfp1x9-flutter-3.0.3-unwrapped
[        ]     • Upstream repository git@github.com:flutter/flutter.git
[        ]     • Framework revision 676cefaaff (2 days ago), 2022-06-22 11:34:49 -0700
[        ]     • Engine revision ffe7b86a1e
[        ]     • Dart version 2.17.5
[        ]     • DevTools version 2.12.2
[  +26 ms] /nix/store/k12ncgasy9zglj2hg723sn18bcn9amzw-androidsdk/libexec/android-sdk/platform-tools/adb: symbol lookup error: /usr/lib/libc.so.6: undefined symbol: _dl_audit_symbind_alt, version GLIBC_PRIVATE
[  +63 ms] [!] Android toolchain - develop for Android devices (Android SDK version 29.0.2)
[        ]     • Android SDK at /nix/store/k12ncgasy9zglj2hg723sn18bcn9amzw-androidsdk/libexec/android-sdk
[        ]     ✗ cmdline-tools component is missing
[        ]       Run `path/to/sdkmanager --install "cmdline-tools;latest"`
[        ]       See https://developer.android.com/studio/command-line for more details.
[        ]     ✗ Android license status unknown.
[        ]       Run `flutter doctor --android-licenses` to accept the SDK licenses.
[        ]       See https://flutter.dev/docs/get-started/install/linux#android-setup for more details.
[        ] [✗] Chrome - develop for the web (Cannot find Chrome executable at google-chrome)
[        ]     ! Cannot find Chrome. Try setting CHROME_EXECUTABLE to a Chrome executable.
[        ] [☠] Linux toolchain - develop for Linux desktop (the doctor check crashed)
[        ]     ✗ Due to an error, the doctor check did not complete. If the error message below is not helpful, please let us know about this issue at https://github.com/flutter/flutter/issues.
[        ]     ✗ ProcessException: Failed to find "pkg-config" in the search path.
[        ]         Command: pkg-config 
[        ]     • #0      LocalProcessManager.run (package:process/src/interface/local_process_manager.dart:87:7)
[        ]       #1      ErrorHandlingProcessManager.run.<anonymous closure> (package:flutter_tools/src/base/error_handling_io.dart:669:24)
[        ]       #2      _run (package:flutter_tools/src/base/error_handling_io.dart:567:20)
[        ]       #3      ErrorHandlingProcessManager.run (package:flutter_tools/src/base/error_handling_io.dart:668:12)
[        ]       #4      LinuxDoctorValidator._libraryIsPresent (package:flutter_tools/src/linux/linux_doctor.dart:186:38)
[        ]       #5      LinuxDoctorValidator.validate (package:flutter_tools/src/linux/linux_doctor.dart:145:20)
[        ]       <asynchronous suspension>
[        ]       #6      Future.any.onValue (dart:async/future.dart:611:5)
[        ]       <asynchronous suspension>
[        ] [✓] Android Studio (version 2021.1)
[        ]     • Android Studio at /nix/store/7h2cj0pmlh4mmf260nsqrrfqgc6vbdvi-android-studio-stable-2021.1.1.21-unwrapped
[        ]     • Flutter plugin version 66.0.1
[        ]     • Dart plugin version 211.7817
[        ]     • Java version OpenJDK Runtime Environment (build 11.0.11+0-b60-7590822)
[        ] [☠] Connected device (the doctor check crashed)
[        ]     ✗ Due to an error, the doctor check did not complete. If the error message below is not helpful, please let us know about this issue at https://github.com/flutter/flutter/issues.
[        ]     ✗ Exception: Unable to run "adb", check your Android SDK installation and ANDROID_SDK_ROOT environment variable: /nix/store/k12ncgasy9zglj2hg723sn18bcn9amzw-androidsdk/libexec/android-sdk/platform-tools/adb
[        ]     • #0      throwToolExit (package:flutter_tools/src/base/common.dart:10:3)
[        ]       #1      AndroidDevices.pollingGetDevices (package:flutter_tools/src/android/android_device_discovery.dart:75:7)
[        ]       <asynchronous suspension>
[        ]       #2      PollingDeviceDiscovery._populateDevices (package:flutter_tools/src/device.dart:435:54)
[        ]       <asynchronous suspension>
[        ]       #3      Future.wait.<anonymous closure> (dart:async/future.dart:521:21)
[        ]       <asynchronous suspension>
[        ]       #4      DeviceManager.getAllConnectedDevices (package:flutter_tools/src/device.dart:191:40)
[        ]       <asynchronous suspension>
[        ]       #5      DeviceValidator.validate (package:flutter_tools/src/doctor.dart:561:34)
[        ]       <asynchronous suspension>
[        ]       #6      Future.any.onValue (dart:async/future.dart:611:5)
[        ]       <asynchronous suspension>
[+6510 ms] [✓] HTTP Host Availability
[        ]     • All required HTTP hosts are available
[        ] ! Doctor found issues in 4 categories.
[   +8 ms] "flutter doctor" took 7,005ms.
[  +45 ms] ensureAnalyticsSent: 42ms
[   +1 ms] Running shutdown hooks
[        ] Shutdown hooks complete
[        ] exiting with code 0
```
when flutter runs adb, it fails with
```
[  +26 ms] /nix/store/k12ncgasy9zglj2hg723sn18bcn9amzw-androidsdk/libexec/android-sdk/platform-tools/adb: symbol lookup error: /usr/lib/libc.so.6: undefined symbol: _dl_audit_symbind_alt, version GLIBC_PRIVATE
```
 though running the same binary manually seems to work fine:
 ```
 /nix/store/k12ncgasy9zglj2hg723sn18bcn9amzw-androidsdk/libexec/android-sdk/platform-tools/adb devices
List of devices attached
22044523020127  device
```
I guess this must have something to do with the fhs env... And I again don't know how to solve it 😞
