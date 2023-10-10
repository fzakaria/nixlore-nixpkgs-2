From: "Fructokinase" <Fructokinase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter android cannot build
Date: Tue, 10 Oct 2023 19:29:26 +0000
Message-ID: <260278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260278
X-GitHub-Login: Fructokinase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Android apps create from flutter cannot be built. This issue popped up after the recent update. I think it was working for when flutter was still 3.10.0 on nixpkgs. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install flutter (3.13.4), jdk17, and install [android tools](https://dl.google.com/android/repository/commandlinetools-linux-8512546_latest.zip) into $ANDROID_SDK_ROOT
2. Create a flutter app: `flutter create myapp`
3. Build the android app: `cd myapp/android && ./gradlew assembleDebug`

This issue has also been reported on [stackoverflow](https://stackoverflow.com/questions/77174188/nixos-issues-with-flutter-run)

### Expected behavior

`gradlew assembleDebug ` should work

### Screenshots

Please see the [stackoverflow link](https://stackoverflow.com/questions/77174188/nixos-issues-with-flutter-run)

### Additional context

Specific issues.

1. [Flutter gradle plugin](https://github.com/flutter/flutter/blob/master/packages/flutter_tools/gradle/build.gradle.kts) attempts to be built under $FLUTTER_SDK/flutter_tools/gradle. Since $FLUTTER_SDK is read only in nix, this causes the issue mentioned. As far as I know, [Gradle includeBuild](https://docs.gradle.org/current/userguide/composite_builds.html#ex-including-a-plugin-build) for plugins have no other way of specifying the buildDir other than directly in the plugin build.gradle file itself. A workaround I found was by patching [build.gradle.kts](https://github.com/flutter/flutter/blob/master/packages/flutter_tools/gradle/build.gradle.kts) with a line like buildDir = File(System.getenv("FLUTTER_GRADLE_PLUGIN_BUILDDIR"))

2. FLUTTER_ROOT points to the wrong root? `flutter doctor -v` points to the unwrapped root. In the android folder for example, local.properties ends up pointing to the unwrapped flutter (I'm assuming unwrapped flutter is not intended to be used directly). I workaround I found was by patching FLUTTER_ROOT in [shared.sh](https://github.com/flutter/flutter/blob/master/bin/internal/shared.sh#L185) to point to the wrapped-linked sdk. Related, I also needed to symlink .git dir from wrapped-link to unwrapped. 

### Notify maintainers
@babariviere @ericdallo @FlafyDev @hacker102

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260278
