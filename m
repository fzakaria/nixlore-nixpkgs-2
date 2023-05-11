From: "storvik" <storvik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `flutter build apk` fails
Date: Thu, 11 May 2023 08:07:05 +0000
Message-ID: <231247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231247
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Tried to update flutter to latest version and cannot seem to build apk. Looks quite similar to #95071, but flutter run does not work either. 

```

💪 Building with sound null safety 💪

Running Gradle task 'assembleRelease'...
Target android_aot_release_android-arm failed: ProcessException: Failed to find "/nix/store/d8bw0xsa3jja3z0hzbl8im78rl2x23z5-flutter-3.7.12-unwrapped/bin/cache/artifacts/engine/android-arm-release/linux-x64/gen_snapshot" in the search path.
  Command: /nix/store/d8bw0xsa3jja3z0hzbl8im78rl2x23z5-flutter-3.7.12-unwrapped/bin/cache/artifacts/engine/android-arm-release/linux-x64/gen_snapshot
Target android_aot_release_android-arm64 failed: ProcessException: Failed to find "/nix/store/d8bw0xsa3jja3z0hzbl8im78rl2x23z5-flutter-3.7.12-unwrapped/bin/cache/artifacts/engine/android-arm64-release/linux-x64/gen_snapshot" in the search path.
  Command: /nix/store/d8bw0xsa3jja3z0hzbl8im78rl2x23z5-flutter-3.7.12-unwrapped/bin/cache/artifacts/engine/android-arm64-release/linux-x64/gen_snapshot
Target android_aot_release_android-x64 failed: ProcessException: Failed to find "/nix/store/d8bw0xsa3jja3z0hzbl8im78rl2x23z5-flutter-3.7.12-unwrapped/bin/cache/artifacts/engine/android-x64-release/linux-x64/gen_snapshot" in the search path.
  Command: /nix/store/d8bw0xsa3jja3z0hzbl8im78rl2x23z5-flutter-3.7.12-unwrapped/bin/cache/artifacts/engine/android-x64-release/linux-x64/gen_snapshot


FAILURE: Build failed with an exception.

* Where:
Script '/nix/store/d8bw0xsa3jja3z0hzbl8im78rl2x23z5-flutter-3.7.12-unwrapped/packages/flutter_tools/gradle/flutter.gradle' line: 1157

* What went wrong:
Execution failed for task ':app:compileFlutterBuildRelease'.
> Process 'command '/nix/store/d8bw0xsa3jja3z0hzbl8im78rl2x23z5-flutter-3.7.12-unwrapped/bin/flutter'' finished with non-zero exit value 1

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.

* Get more help at https://help.gradle.org

BUILD FAILED in 2s
Running Gradle task 'assembleRelease'...                            3.1s
Gradle task assembleRelease failed with exit code 1
```


### Steps To Reproduce
Steps to reproduce the behavior:
1. Clone: https://github.com/babariviere/flutter-nix-hello-world
2. `nix develop` and `flutter build apk`. Everything builds
3. Exit shell and `nix flake update` 
4. Comment out `emulatorVersion` and add "33" to `platformVersion` in `./nix/android.nix`. 
5. `nix develop` and `flutter clean && flutter build apk`. Error returned. 

### Additional context
Error says that it's looking for `/nix/store/d8bw0xsa3jja3z0hzbl8im78rl2x23z5-flutter-3.7.12-unwrapped/bin/cache/artifacts/engine/android-arm-release/linux-x64/gen_snapshot`, this does not seem to exist. However `gen_snapshot` seems to be placed one dir up: `/nix/store/d8bw0xsa3jja3z0hzbl8im78rl2x23z5-flutter-3.7.12-unwrapped/bin/cache/artifacts/engine/android-arm-release/gen_snapshot`.

### Notify maintainers
@babariviere @hacker1024 @gilice @ericdallo 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.26, NixOS, 23.05 (Stoat), 23.05.20230430.da45bf6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - nixpkgs: `/nix/store/3rfn91lqch3wchpgqamxl8sazbpnxbm9-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231247
