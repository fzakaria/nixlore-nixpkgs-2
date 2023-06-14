From: "yakimant" <yakimant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Android SDK Tools broken: Cannot locate latest build tools
Date: Wed, 14 Jun 2023 10:12:20 +0000
Message-ID: <237721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237721
X-GitHub-Login: yakimant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
**Android SDK Tools** are broken. For example running `apkanalyzer` from them:
```console
Exception in thread "main" java.lang.IllegalStateException: Cannot locate latest build tools
        at com.android.tools.apk.analyzer.AaptInvoker.getPathToAapt(AaptInvoker.java:99)
        at com.android.tools.apk.analyzer.AaptInvoker.<init>(AaptInvoker.java:41)
        at com.android.tools.apk.analyzer.ApkAnalyzerCli.getAaptInvokerFromSdk(ApkAnalyzerCli.java:278)
        at com.android.tools.apk.analyzer.ApkAnalyzerCli.main(ApkAnalyzerCli.java:129)
```
#### Possible reason
#208793, `build-tools` are not linked to `tools`
https://github.com/NixOS/nixpkgs/blob/6d1d80a232a355a65dc4d3bfea1f108e8dac1340/pkgs/development/mobile/androidenv/compose-android-packages.nix#L147-L156

#### Possible fix
Add a link, but it will couse infinite cycle, as `build-tools` also links to the `tools`.

#### Workaround
Switch to **JDK11** and **Android SDK Command-Line Tools**

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run a shell with `androidenv`
2. Run `apkanalyzer` from `${ANDROID_HOME}/tools/bin/apkanalyzer`

### Expected behavior
Should print help

### Additional context
**SDK Tools** can only run on **JDK8**

### Notify maintainers
@hadilq

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.3.0, macOS 13.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.4`
 - channels(status): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237721
