From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot from pkgsMusl does not boot
Date: Sat, 03 Dec 2022 23:46:17 +0000
Message-ID: <196261.c1336279879@nixpkgs.nixlore.dev>
In-Reply-To: <196261@nixpkgs.nixlore.dev>
References: <196261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196261#issuecomment-1336279879
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected this, first within nixpkgs:
```
3869ce784e80445cc6037999b087e7ca61ebf60f is the first bad commit
commit 3869ce784e80445cc6037999b087e7ca61ebf60f
Author: Andreas Rammhold <andreas@rammhold.de>
Date:   Sun Dec 12 03:56:45 2021 +0100

    systemd: 249.7 -> 250.3

 .../from_md/release-notes/rl-2205.section.xml      |   5 +
 nixos/doc/manual/release-notes/rl-2205.section.md  |   2 +
 ...e-units-for-uninitialised-encrypted-devic.patch |   4 +-
 ...002-Don-t-try-to-unmount-nix-or-nix-store.patch |   8 +-
 .../linux/systemd/0003-Fix-NixOS-containers.patch  |  10 +-
 .../0004-Look-for-fsck-in-the-right-place.patch    |   6 +-
 ...-Add-some-NixOS-specific-unit-directories.patch |  18 +-
 ...rid-of-a-useless-message-in-user-sessions.patch |   8 +-
 ...ocaled-timedated-disable-methods-that-cha.patch |  10 +-
 .../linux/systemd/0008-Fix-hwdb-paths.patch        |   4 +-
 ...Change-usr-share-zoneinfo-to-etc-zoneinfo.patch |  22 +--
 ...10-localectl-use-etc-X11-xkb-for-list-x11.patch |   8 +-
 ...-create-statedir-and-don-t-touch-prefixdi.patch |  12 +-
 ...stemd-environment-when-calling-generators.patch |   8 +-
 .../0013-add-rootprefix-to-lookup-dir-paths.patch  |   6 +-
 ...tdown-execute-scripts-in-etc-systemd-syst.patch |  10 +-
 ...ep-execute-scripts-in-etc-systemd-system-.patch |   6 +-
 ...-nodes.service-Update-ConditionFileNotEmp.patch |  23 +--
 ...h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch |   6 +-
 ...0018-pkg-config-derive-prefix-from-prefix.patch |   4 +-
 ...9-core-handle-lookup-paths-being-symlinks.patch |  14 +-
 pkgs/os-specific/linux/systemd/default.nix         | 189 ++++++++++++++-------
 22 files changed, 224 insertions(+), 159 deletions(-)

```
Then within systemd:
```
1224d57ba533c8cda8a5b610588b7032b07492e1 is the first bad commit
commit 1224d57ba533c8cda8a5b610588b7032b07492e1
Author: Jan Janssen <medhefgo@web.de>
Date:   Tue Oct 26 10:56:17 2021 +0200

    sd-boot: Always compile with -ffreestanding and -fshort-wchar
    
    This is not a hosted environment and we should not pretend otherwise
    if -ffreestanding is not supported.
    
    With EFI strings being in UCS2, it is not supported to build without
    -fshort-wchar as gcc/clang default to a w_char_t size of 4 bytes.
    
    This also makes the charset for wide chars explicit on gcc. This way
    we get a nice error message if anyone ever tries to add 💩 to strings.

 src/boot/efi/meson.build | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
```
In the end, it builds and boots even in later versions when removing the `fwide-exec-charset` parameter again:
```diff
diff --git a/src/boot/efi/meson.build b/src/boot/efi/meson.build
index 299a01b9be..68257e8a47 100644
--- a/src/boot/efi/meson.build
+++ b/src/boot/efi/meson.build
@@ -180,7 +180,6 @@ efi_cflags = cc.get_supported_arguments(
                 '-fno-stack-protector',
                 '-fno-strict-aliasing',
                 '-fpic',
-                '-fwide-exec-charset=UCS2',
                 '-Wall',
                 '-Wextra',
                 '-Wsign-compare',
```
