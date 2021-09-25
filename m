From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cpio: buggy upstream patch in nixpkgs master
Date: Sat, 25 Sep 2021 08:40:54 +0000
Message-ID: <139399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139399
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Practical consequence: `pkgsi686Linux.linux` [fails](https://hydra.nixos.org/build/154224895#tabs-summary) with
```
  CHK     kernel/kheaders_data.tar.xz
  GEN     kernel/kheaders_data.tar.xz
cpio: t.h: Cannot stat: No such file or directory
cpio: tor.h: Cannot stat: No such file or directory
cpio: /s2mpu02.h: Cannot stat: No such file or directory
cpio: /brcmstb.h: Cannot stat: No such file or directory
cpio: bflush.h: Cannot stat: No such file or directory
cpio: estart.h: Cannot stat: No such file or directory
cpio: _types.h: Cannot stat: No such file or directory
cpio: nfnetlink_log.h: Cannot stat: No such file or directory
cpio: _ipt.h: Cannot stat: No such file or directory
cpio: blank line ignored
make[2]: *** [../kernel/Makefile:151: kernel/kheaders_data.tar.xz] Error 2
make[1]: *** [/build/linux-5.10.68/Makefile:1822: kernel] Error 2
make: *** [../Makefile:185: __sub-make] Error 2
```
(this log snippet is cleaner thanks to `--cores 1`)
I checked that it really is the patch by applying
```diff
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -316,7 +316,10 @@ stdenv.mkDerivation ((drvAttrs config stdenv.hostPlatform.linux-kernel kernelPat
       ++ optional  (lib.versionAtLeast version "4.14" && lib.versionOlder version "5.8") libelf
       # Removed util-linuxMinimal since it should not be a dependency.
       ++ optionals (lib.versionAtLeast version "4.16") [ bison flex ]
-      ++ optionals (lib.versionAtLeast version "5.2")  [ cpio pahole ]
+      ++ optionals (lib.versionAtLeast version "5.2")  [
+            (cpio.overrideAttrs (_: { patches = null; }))
+            pahole
+          ]
       ++ optional  (lib.versionAtLeast version "5.8")  elfutils
       ;
 
```

Some bugs are discussed in the upstream ML thread: https://lists.gnu.org/archive/html/bug-cpio/2021-08/msg00000.html

I'm not sure about the best approach for us so far; the rebuild amounts complicate this.  Perhaps just temporarily fixup the kernel build and get a properly fixed cpio with the next `staging-next` iteration?

I expect that three to five upstream commits will be needed; maybe just the whole diff since the last release.  https://git.savannah.gnu.org/cgit/cpio.git/log/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139399
