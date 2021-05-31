From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gradle: cannot build i686 version on x86_64 machine
Date: Mon, 31 May 2021 12:34:37 +0000
Message-ID: <125079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125079
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

Cannot build `pkgsi686Linux.gradle_6` nor `pkgsi686Linux.gradle_7` on x86_64, results in the following error:
```
post-installation fixup
/build/gradle-6.8.3/patching /build/gradle-6.8.3
java.io.FileNotFoundException: /nix/store/ccbj8nmfqdhlbr5w706jqis5k197xsg5-gradle-6.8.3/lib/gradle/lib/native-platform-linux-i386-0.22-milestone-9.jar (No such file or directory)
        at java.io.FileInputStream.open0(Native Method)
        at java.io.FileInputStream.open(FileInputStream.java:195)
        at java.io.FileInputStream.<init>(FileInputStream.java:138)
        at java.io.FileInputStream.<init>(FileInputStream.java:93)
        at sun.tools.jar.Main.run(Main.java:307)
        at sun.tools.jar.Main.main(Main.java:1288)
```
**To Reproduce**
Steps to reproduce the behavior:
1. Change directory to `nixpkgs` (master branch).
2. `nix-build -I nixpkgs=. --keep-failed --keep-going -A pkgsi686Linux.gradle_6`

**Expected behavior**
Builds without errors.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.119, NixOS, 20.09.4159.a7064e23973 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-20.09.4234.eae0cabc124"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125079
