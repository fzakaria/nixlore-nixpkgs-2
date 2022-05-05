From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] treewide: split man output
Date: Thu, 05 May 2022 14:39:46 +0000
Message-ID: <171666.patch.d2f0b58ffce7@nixpkgs.nixlore.dev>
In-Reply-To: <171666@nixpkgs.nixlore.dev>
References: <171666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171666/commits/d2f0b58ffce725a35354f89a5eac584608de2ff7
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/ed/generic.nix          |  2 ++
 pkgs/applications/editors/nano/default.nix        |  2 +-
 pkgs/applications/editors/vim/common.nix          |  2 +-
 pkgs/applications/file-managers/mc/default.nix    |  2 ++
 .../networking/browsers/w3m/default.nix           |  2 ++
 .../networking/sniffers/wireshark/default.nix     |  2 +-
 .../networking/sync/rsync/default.nix             |  2 ++
 .../applications/networking/sync/rsync/rrsync.nix |  1 +
 .../version-management/git/default.nix            |  2 +-
 .../version-management/gitweb/default.nix         |  1 +
 .../version-management/mercurial/default.nix      |  2 ++
 .../version-management/tig/default.nix            |  2 ++
 pkgs/applications/virtualization/crun/default.nix |  2 ++
 pkgs/data/misc/mailcap/default.nix                |  4 +++-
 pkgs/data/misc/shared-mime-info/default.nix       |  2 +-
 pkgs/development/libraries/boehm-gc/default.nix   |  2 +-
 pkgs/development/libraries/cracklib/default.nix   |  2 ++
 pkgs/development/libraries/fontconfig/default.nix |  6 +++---
 pkgs/development/libraries/freetype/default.nix   |  2 +-
 pkgs/development/libraries/gdbm/default.nix       |  2 ++
 pkgs/development/libraries/jemalloc/default.nix   |  2 ++
 pkgs/development/libraries/judy/default.nix       |  2 ++
 pkgs/development/libraries/kerberos/krb5.nix      |  9 ++++++---
 pkgs/development/libraries/libarchive/default.nix |  4 ++--
 pkgs/development/libraries/libdmtx/default.nix    |  2 ++
 pkgs/development/libraries/libedit/default.nix    |  2 +-
 pkgs/development/libraries/libev/default.nix      |  2 ++
 pkgs/development/libraries/libewf/default.nix     |  2 ++
 pkgs/development/libraries/libidn2/default.nix    |  2 +-
 pkgs/development/libraries/libivykis/default.nix  |  2 ++
 pkgs/development/libraries/libmd/default.nix      |  6 ++++--
 pkgs/development/libraries/libpcap/default.nix    |  2 ++
 .../development/libraries/libpipeline/default.nix |  2 ++
 pkgs/development/libraries/librsync/default.nix   |  2 ++
 pkgs/development/libraries/libxcrypt/default.nix  |  5 +----
 pkgs/development/libraries/polkit/default.nix     |  2 +-
 pkgs/development/libraries/popt/default.nix       |  2 ++
 pkgs/development/libraries/sqlite/default.nix     |  2 +-
 pkgs/development/libraries/talloc/default.nix     |  2 ++
 pkgs/development/libraries/ti-rpc/default.nix     |  2 +-
 pkgs/development/libraries/xxHash/default.nix     |  2 ++
 pkgs/development/libraries/zlib/default.nix       |  2 +-
 pkgs/development/tools/misc/lsof/default.nix      |  2 ++
 pkgs/development/tools/misc/patchelf/default.nix  |  2 ++
 pkgs/development/tools/misc/patchelf/unstable.nix |  2 ++
 pkgs/development/tools/misc/strace/default.nix    |  2 ++
 pkgs/os-specific/linux/apparmor/default.nix       |  8 +++++++-
 pkgs/os-specific/linux/bridge-utils/default.nix   |  2 ++
 pkgs/os-specific/linux/cifs-utils/default.nix     |  2 ++
 pkgs/os-specific/linux/cpufrequtils/default.nix   |  2 ++
 pkgs/os-specific/linux/dmidecode/default.nix      |  2 ++
 pkgs/os-specific/linux/dmraid/default.nix         |  2 ++
 pkgs/os-specific/linux/fuse/common.nix            |  6 +++---
 pkgs/os-specific/linux/hdparm/default.nix         |  2 ++
 pkgs/os-specific/linux/iproute/default.nix        |  2 +-
 pkgs/os-specific/linux/iputils/default.nix        |  2 +-
 pkgs/os-specific/linux/iw/default.nix             |  2 ++
 pkgs/os-specific/linux/kbd/default.nix            |  8 ++++----
 pkgs/os-specific/linux/kexec-tools/default.nix    |  2 ++
 pkgs/os-specific/linux/kmod/default.nix           |  2 +-
 pkgs/os-specific/linux/lksctp-tools/default.nix   |  2 ++
 pkgs/os-specific/linux/lm-sensors/default.nix     |  2 ++
 pkgs/os-specific/linux/mdadm/default.nix          |  2 ++
 pkgs/os-specific/linux/net-tools/default.nix      |  2 ++
 pkgs/os-specific/linux/nftables/default.nix       |  2 ++
 pkgs/os-specific/linux/procps-ng/default.nix      |  2 ++
 pkgs/os-specific/linux/sdparm/default.nix         |  2 ++
 pkgs/os-specific/linux/syslinux/default.nix       |  2 ++
 pkgs/os-specific/linux/sysstat/default.nix        |  2 ++
 pkgs/os-specific/linux/wireless-tools/default.nix |  2 ++
 pkgs/os-specific/linux/wpa_supplicant/default.nix |  2 ++
 pkgs/os-specific/linux/zfs/generic.nix            |  4 +++-
 pkgs/servers/gpm/default.nix                      |  2 ++
 pkgs/servers/sql/mariadb/connector-c/default.nix  |  2 +-
 pkgs/servers/x11/xorg/overrides.nix               | 15 +++++++++++----
 pkgs/tools/archivers/cpio/default.nix             |  2 ++
 pkgs/tools/archivers/gnutar/default.nix           |  2 +-
 pkgs/tools/archivers/unzip/default.nix            |  1 +
 pkgs/tools/archivers/zip/default.nix              |  2 ++
 pkgs/tools/backup/dar/default.nix                 |  2 +-
 pkgs/tools/compression/brotli/default.nix         |  2 +-
 pkgs/tools/compression/lz4/default.nix            |  2 +-
 pkgs/tools/filesystems/bcache-tools/default.nix   |  2 ++
 pkgs/tools/filesystems/btrfs-progs/default.nix    |  2 ++
 pkgs/tools/filesystems/dosfstools/default.nix     |  2 ++
 pkgs/tools/filesystems/exfat/default.nix          |  2 ++
 pkgs/tools/filesystems/f2fs-tools/default.nix     |  2 ++
 pkgs/tools/filesystems/fuse-overlayfs/default.nix |  2 ++
 pkgs/tools/filesystems/gpart/default.nix          |  2 ++
 pkgs/tools/filesystems/jfsutils/default.nix       |  2 ++
 pkgs/tools/filesystems/mtools/default.nix         |  2 ++
 pkgs/tools/filesystems/nilfs-utils/default.nix    |  2 ++
 pkgs/tools/filesystems/reiserfsprogs/default.nix  |  2 ++
 pkgs/tools/filesystems/sshfs-fuse/common.nix      |  2 ++
 pkgs/tools/filesystems/xfsprogs/default.nix       |  2 +-
 pkgs/tools/misc/abduco/default.nix                |  2 ++
 pkgs/tools/misc/bc/default.nix                    |  2 ++
 pkgs/tools/misc/ccze/default.nix                  |  2 ++
 pkgs/tools/misc/coreutils/default.nix             |  3 ++-
 pkgs/tools/misc/dvtm/dvtm.nix                     |  2 ++
 pkgs/tools/misc/ethtool/default.nix               |  2 ++
 pkgs/tools/misc/findutils/default.nix             |  2 +-
 pkgs/tools/misc/grc/default.nix                   |  2 ++
 pkgs/tools/misc/lnav/default.nix                  |  2 ++
 pkgs/tools/misc/most/default.nix                  |  2 +-
 pkgs/tools/misc/ms-sys/default.nix                |  2 ++
 pkgs/tools/misc/riemann-c-client/default.nix      |  2 +-
 pkgs/tools/misc/screen/default.nix                |  2 ++
 pkgs/tools/misc/screenfetch/default.nix           |  4 +++-
 .../misc/thin-provisioning-tools/default.nix      |  2 ++
 pkgs/tools/networking/dhcpcd/default.nix          |  2 ++
 pkgs/tools/networking/fping/default.nix           |  2 ++
 pkgs/tools/networking/inetutils/default.nix       |  2 +-
 pkgs/tools/networking/mtr/default.nix             |  2 ++
 pkgs/tools/networking/ookla-speedtest/default.nix |  4 +++-
 pkgs/tools/networking/openresolv/default.nix      |  2 ++
 pkgs/tools/networking/openssh/common.nix          |  4 +++-
 pkgs/tools/networking/openssh/copyid.nix          |  3 ++-
 pkgs/tools/networking/slirp4netns/default.nix     |  2 ++
 pkgs/tools/networking/socat/default.nix           |  2 ++
 pkgs/tools/networking/tcpdump/default.nix         |  2 ++
 pkgs/tools/networking/wget/default.nix            |  2 ++
 pkgs/tools/security/ccrypt/default.nix            |  2 ++
 pkgs/tools/security/gnupg/1compat.nix             |  2 ++
 pkgs/tools/security/gnupg/24.nix                  |  2 ++
 pkgs/tools/security/mkpasswd/default.nix          |  2 ++
 pkgs/tools/security/sudo/default.nix              |  2 ++
 pkgs/tools/system/ddrescue/default.nix            |  2 ++
 pkgs/tools/system/efibootmgr/default.nix          |  2 ++
 pkgs/tools/system/gptfdisk/default.nix            |  2 ++
 pkgs/tools/system/htop/default.nix                |  2 ++
 pkgs/tools/system/inxi/default.nix                |  2 ++
 pkgs/tools/system/ioping/default.nix              |  2 ++
 pkgs/tools/system/logrotate/default.nix           |  2 ++
 pkgs/tools/system/pciutils/default.nix            |  2 ++
 pkgs/tools/system/sg3_utils/default.nix           |  2 ++
 pkgs/tools/system/smartmontools/default.nix       |  2 ++
 pkgs/tools/system/testdisk/default.nix            |  2 ++
 pkgs/tools/system/tree/default.nix                |  2 ++
 pkgs/tools/system/which/default.nix               |  2 ++
 pkgs/tools/text/diffutils/default.nix             |  2 +-
 pkgs/tools/text/gnugrep/default.nix               |  2 +-
 pkgs/tools/text/gnupatch/default.nix              |  2 ++
 pkgs/tools/text/gnused/default.nix                |  2 +-
 pkgs/top-level/perl-packages.nix                  |  6 ++++++
 145 files changed, 290 insertions(+), 62 deletions(-)

diff --git a/pkgs/applications/editors/ed/generic.nix b/pkgs/applications/editors/ed/generic.nix
index 70ec6badf25e..6ab5b8b65a61 100644
--- a/pkgs/applications/editors/ed/generic.nix
+++ b/pkgs/applications/editors/ed/generic.nix
@@ -18,6 +18,8 @@
 stdenv.mkDerivation {
   inherit pname version src patches;
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ lzip ];
 
   configureFlags = [
diff --git a/pkgs/applications/editors/nano/default.nix b/pkgs/applications/editors/nano/default.nix
index a8e24956fda8..509ad4985be4 100644
--- a/pkgs/applications/editors/nano/default.nix
+++ b/pkgs/applications/editors/nano/default.nix
@@ -24,7 +24,7 @@ in stdenv.mkDerivation rec {
   nativeBuildInputs = [ texinfo ] ++ lib.optional enableNls gettext;
   buildInputs = [ ncurses ] ++ lib.optional (!enableTiny) file;
 
-  outputs = [ "out" "info" ];
+  outputs = [ "out" "info" "man" ];
 
   configureFlags = [
     "--sysconfdir=/etc"
diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
index 5aab7711cf3e..fc7fd67ed982 100644
--- a/pkgs/applications/editors/vim/common.nix
+++ b/pkgs/applications/editors/vim/common.nix
@@ -2,7 +2,7 @@
 rec {
   version = "9.1.0075";
 
-  outputs = [ "out" "xxd" ];
+  outputs = [ "out" "xxd" "man" ];
 
   src = fetchFromGitHub {
     owner = "vim";
diff --git a/pkgs/applications/file-managers/mc/default.nix b/pkgs/applications/file-managers/mc/default.nix
index 08bfe6205fde..a5d7b86a8c94 100644
--- a/pkgs/applications/file-managers/mc/default.nix
+++ b/pkgs/applications/file-managers/mc/default.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-JBkc+GZ2dbjjH8Sp0YoKZb3AWYwsXE6gkklM0Tq0qxo=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ pkg-config unzip ]
     # The preFixup hook rewrites the binary, which invaliates the code
     # signature. Add the fixup hook to sign the output.
diff --git a/pkgs/applications/networking/browsers/w3m/default.nix b/pkgs/applications/networking/browsers/w3m/default.nix
index 5d2ea47b34c6..a512cd542b88 100644
--- a/pkgs/applications/networking/browsers/w3m/default.nix
+++ b/pkgs/applications/networking/browsers/w3m/default.nix
@@ -53,6 +53,8 @@ in stdenv.mkDerivation rec {
     sed -ie 's!mktable.*:.*!mktable:!' Makefile.in
   '';
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ pkg-config gettext ];
   buildInputs = [ ncurses boehmgc zlib ]
     ++ lib.optional sslSupport openssl
diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
index deae24ec6547..7223fd14ad1e 100644
--- a/pkgs/applications/networking/sniffers/wireshark/default.nix
+++ b/pkgs/applications/networking/sniffers/wireshark/default.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
   pname = "wireshark-${if withQt then "qt" else "cli"}";
   version = "4.2.2";
 
-  outputs = [ "out" "dev" ];
+  outputs = [ "out" "dev" "man" ];
 
   src = fetchFromGitLab {
     repo = "wireshark";
diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
index 0d8b3d78ec05..e2ac07586e6f 100644
--- a/pkgs/applications/networking/sync/rsync/default.nix
+++ b/pkgs/applications/networking/sync/rsync/default.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-Tn2dP27RCHjFjF+3JKZ9rPS2qsc0CxPkiPstxBNG8rs=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ perl ];
 
   patches = [
diff --git a/pkgs/applications/networking/sync/rsync/rrsync.nix b/pkgs/applications/networking/sync/rsync/rrsync.nix
index 09f9ab22f335..87796d0b2b86 100644
--- a/pkgs/applications/networking/sync/rsync/rrsync.nix
+++ b/pkgs/applications/networking/sync/rsync/rrsync.nix
@@ -27,5 +27,6 @@ stdenv.mkDerivation {
 
   meta = rsync.meta // {
     description = "A helper to run rsync-only environments from ssh-logins";
+    outputsToInstall = [ "out" ];
   };
 }
diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 24eb5c15f5e6..e232a341402f 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-VEZgPnPZEXgdJZ5WV1Dc0nekKDbI45LKyRzxN6qbduw=";
   };
 
-  outputs = [ "out" ] ++ lib.optional withManual "doc";
+  outputs = [ "out" ] ++ lib.optionals withManual [ "doc" "man" ];
   separateDebugInfo = true;
 
   hardeningDisable = [ "format" ];
diff --git a/pkgs/applications/version-management/gitweb/default.nix b/pkgs/applications/version-management/gitweb/default.nix
index 2c8d7eedc2d9..0ee4cfae70e5 100644
--- a/pkgs/applications/version-management/gitweb/default.nix
+++ b/pkgs/applications/version-management/gitweb/default.nix
@@ -23,5 +23,6 @@ in buildEnv {
 
   meta = git.meta // {
     maintainers = with lib.maintainers; [ ];
+    outputsToInstall = [ "out" ];
   };
 }
diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
index 058d01233889..16bf4f5a726e 100644
--- a/pkgs/applications/version-management/mercurial/default.nix
+++ b/pkgs/applications/version-management/mercurial/default.nix
@@ -42,6 +42,8 @@ let
     } else null;
     cargoRoot = if rustSupport then "rust" else null;
 
+    outputs = [ "out" "man" ];
+
     propagatedBuildInputs = lib.optional re2Support fb-re2
       ++ lib.optional gitSupport pygit2
       ++ lib.optional highlightSupport pygments;
diff --git a/pkgs/applications/version-management/tig/default.nix b/pkgs/applications/version-management/tig/default.nix
index 1cce34df66ad..7290dc52045e 100644
--- a/pkgs/applications/version-management/tig/default.nix
+++ b/pkgs/applications/version-management/tig/default.nix
@@ -13,6 +13,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-VuuqR5fj0YvqIfVPH7N3rpAfIbcTwOx9W3H60saCToQ=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ makeWrapper autoreconfHook asciidoc xmlto docbook_xsl docbook_xml_dtd_45 findXMLCatalogs pkg-config ];
 
   autoreconfFlags = [ "-I" "tools" "-v" ];
diff --git a/pkgs/applications/virtualization/crun/default.nix b/pkgs/applications/virtualization/crun/default.nix
index 336321d09a20..f35867ee1868 100644
--- a/pkgs/applications/virtualization/crun/default.nix
+++ b/pkgs/applications/virtualization/crun/default.nix
@@ -49,6 +49,8 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook go-md2man pkg-config python3 ];
 
   buildInputs = [ criu libcap libseccomp systemd yajl ];
diff --git a/pkgs/data/misc/mailcap/default.nix b/pkgs/data/misc/mailcap/default.nix
index 06c8047e1cab..0794bc229497 100644
--- a/pkgs/data/misc/mailcap/default.nix
+++ b/pkgs/data/misc/mailcap/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-Xuou8XswSXe6PsuHr61DGfoEQPgl5Pb7puj6L/64h4U=";
   };
 
+  outputs = [ "out" "man" ];
+
   installPhase = ''
     runHook preInstall
 
@@ -17,7 +19,7 @@ stdenv.mkDerivation rec {
 
     install -D -m0644 nginx-mime.types $out/etc/nginx/mime.types
     install -D -m0644 -t $out/etc mailcap mime.types
-    install -D -m0644 -t $out/share/man/man5 mailcap.5
+    install -D -m0644 -t $man/share/man/man5 mailcap.5
 
     runHook postInstall
   '';
diff --git a/pkgs/data/misc/shared-mime-info/default.nix b/pkgs/data/misc/shared-mime-info/default.nix
index 6bad73e68392..442202a6ec53 100644
--- a/pkgs/data/misc/shared-mime-info/default.nix
+++ b/pkgs/data/misc/shared-mime-info/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   pname = "shared-mime-info";
   version = "2.4";
 
-  outputs = [ "out" "dev" ];
+  outputs = [ "out" "dev" "man" ];
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
diff --git a/pkgs/development/libraries/boehm-gc/default.nix b/pkgs/development/libraries/boehm-gc/default.nix
index 6da88ee8258f..b0258dc5425b 100644
--- a/pkgs/development/libraries/boehm-gc/default.nix
+++ b/pkgs/development/libraries/boehm-gc/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-KHijT4BBKfDvTpHpwognN+3ZXoC6JabBTFSYFyOUT9o=";
   };
 
-  outputs = [ "out" "dev" "doc" ];
+  outputs = [ "out" "dev" "doc" "man" ];
   separateDebugInfo = stdenv.isLinux && stdenv.hostPlatform.libc != "musl";
 
   nativeBuildInputs = [
diff --git a/pkgs/development/libraries/cracklib/default.nix b/pkgs/development/libraries/cracklib/default.nix
index 4c0badf3df7c..9bc6d5332c43 100644
--- a/pkgs/development/libraries/cracklib/default.nix
+++ b/pkgs/development/libraries/cracklib/default.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-yosEmjwtOyIloejRXWE3mOvHSOOVA4jtomlN5Qe6YCA=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) buildPackages.cracklib;
   buildInputs = [ zlib gettext ];
 
diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index 9ff72c202193..414f51c6d2ea 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -16,13 +16,13 @@ stdenv.mkDerivation rec {
   pname = "fontconfig";
   version = "2.15.0";
 
-  outputs = [ "bin" "dev" "lib" "out" ]; # $out contains all the config
-
   src = fetchurl {
     url = "https://www.freedesktop.org/software/fontconfig/release/${pname}-${version}.tar.xz";
     hash = "sha256-Y6BljQ4G4PqIYQZFK1jvBPIfWCAuoCqUw53g0zNdfA4=";
   };
 
+  outputs = [ "bin" "dev" "lib" "out" "man" ]; # $out contains all the config
+
   nativeBuildInputs = [
     autoreconfHook
     gperf
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
     mv fonts.conf.tmp $out/etc/fonts/fonts.conf
     # We don't keep section 3 of the manpages, as they are quite large and
     # probably not so useful.
-    rm -r $bin/share/man/man3
+    rm -r $man/share/man/man3
   '';
 
   meta = with lib; {
diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
index 68e08a1a8b5f..80e2d2e7a28a 100644
--- a/pkgs/development/libraries/freetype/default.nix
+++ b/pkgs/development/libraries/freetype/default.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     ./enable-table-validation.patch
   ] ++ lib.optional useEncumberedCode ./enable-subpixel-rendering.patch;
 
-  outputs = [ "out" "dev" ];
+  outputs = [ "out" "dev" "man" ];
 
   configureFlags = [ "--bindir=$(dev)/bin" "--enable-freetype-config" ];
 
diff --git a/pkgs/development/libraries/gdbm/default.nix b/pkgs/development/libraries/gdbm/default.nix
index e1a3def0ba42..2ec83666d2e5 100644
--- a/pkgs/development/libraries/gdbm/default.nix
+++ b/pkgs/development/libraries/gdbm/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-dLEIHSH/8TrkvXwW5dblBKTCb3zeHcoNljpIQXS7ys0=";
   };
 
+  outputs = [ "out" "man" ];
+
   doCheck = true; # not cross;
 
   # Linking static stubs on cygwin requires correct ordering.
diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
index 8a3b8658fbb8..d8f7b4e65db0 100644
--- a/pkgs/development/libraries/jemalloc/default.nix
+++ b/pkgs/development/libraries/jemalloc/default.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  outputs = [ "out" "man" ];
+
   configureFlags =
     # see the comment on stripPrefix
     lib.optional stripPrefix "--with-jemalloc-prefix="
diff --git a/pkgs/development/libraries/judy/default.nix b/pkgs/development/libraries/judy/default.nix
index 618aee498466..7c4db58a6b6e 100644
--- a/pkgs/development/libraries/judy/default.nix
+++ b/pkgs/development/libraries/judy/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "1sv3990vsx8hrza1mvq3bhvv9m6ff08y4yz7swn6znszz24l0w6j";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook ];
   depsBuildBuild = [ pkgsBuildBuild.stdenv.cc ];
   patches = [ ./cross.patch ];
diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
index bfa2974bdc5b..84b376b92f8e 100644
--- a/pkgs/development/libraries/kerberos/krb5.nix
+++ b/pkgs/development/libraries/kerberos/krb5.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-lWCUGp2EPAJDpxsXp6xv4xx867W845g9t55Srn6FBJE=";
   };
 
-  outputs = [ "out" "dev" ];
+  outputs = [ "out" "dev" "man" ];
 
   configureFlags = [ "--localstatedir=/var/lib" ]
     # krb5's ./configure does not allow passing --enable-shared and --enable-static at the same time.
@@ -92,8 +92,9 @@ stdenv.mkDerivation rec {
   installPhase = lib.optionalString libOnly ''
     runHook preInstall
 
-    mkdir -p "$out"/{bin,sbin,lib/pkgconfig,share/{et,man/man1}} \
-      "$dev"/include/{gssapi,gssrpc,kadm5,krb5}
+    mkdir -p "$out"/{bin,sbin,lib/pkgconfig,share/et} \
+      "$dev"/include/{gssapi,gssrpc,kadm5,krb5} \
+      "$man"/share/man/man1
     for folder in $libFolders; do
       $MAKE -C $folder install
     done
@@ -104,6 +105,8 @@ stdenv.mkDerivation rec {
   # not via outputBin, due to reference from libkrb5.so
   postInstall = ''
     moveToOutput bin/krb5-config "$dev"
+  '' + lib.optionalString (!libOnly) ''
+    rmdir "$man"/share/man/cat{1,5,7,8}
   '';
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
index d58ba0bc5c5c..7312fee2a136 100644
--- a/pkgs/development/libraries/libarchive/default.nix
+++ b/pkgs/development/libraries/libarchive/default.nix
@@ -46,8 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  outputs = [ "out" "lib" "dev" ];
-
   postPatch = let
     skipTestPaths = [
       # test won't work in nix sandbox
@@ -70,6 +68,8 @@ stdenv.mkDerivation (finalAttrs: {
     ${lib.concatStringsSep "\n" (map removeTest skipTestPaths)}
   '';
 
+  outputs = [ "out" "lib" "dev" "man" ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
diff --git a/pkgs/development/libraries/libdmtx/default.nix b/pkgs/development/libraries/libdmtx/default.nix
index 4c5ef2c33140..dcec526bac54 100644
--- a/pkgs/development/libraries/libdmtx/default.nix
+++ b/pkgs/development/libraries/libdmtx/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-UQy8iFfl8BNT5cBUMVF1tIScFPfHekSofaebtel9JWk=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook pkg-config ];
 
   meta = {
diff --git a/pkgs/development/libraries/libedit/default.nix b/pkgs/development/libraries/libedit/default.nix
index 97636e36e848..49772d7fb755 100644
--- a/pkgs/development/libraries/libedit/default.nix
+++ b/pkgs/development/libraries/libedit/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-TugYK25WkpDn0fRPD3jayHFrNfZWt2Uo9pnGnJiBTa0=";
   };
 
-  outputs = [ "out" "dev" ];
+  outputs = [ "out" "dev" "man" ];
 
   # Have `configure' avoid `/usr/bin/nroff' in non-chroot builds.
   # NROFF = "${groff}/bin/nroff";
diff --git a/pkgs/development/libraries/libev/default.nix b/pkgs/development/libraries/libev/default.nix
index 750cb3974cf7..59dec01602f2 100644
--- a/pkgs/development/libraries/libev/default.nix
+++ b/pkgs/development/libraries/libev/default.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
     sha256 = "1sjs4324is7fp21an4aas2z4dwsvs6z4xwrmp72vwpq1s6wbfzjh";
   };
 
+  outputs = [ "out" "man" ];
+
   configureFlags = lib.optional (static) "LDFLAGS=-static";
 
   meta = {
diff --git a/pkgs/development/libraries/libewf/default.nix b/pkgs/development/libraries/libewf/default.nix
index dffacc7d276c..c03daef99d8f 100644
--- a/pkgs/development/libraries/libewf/default.nix
+++ b/pkgs/development/libraries/libewf/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-7AjUEaXasOzJV9ErZK2a4HMTaqhcBbLKd8M+A5SbKrc=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ zlib openssl libuuid ]
     ++ lib.optionals stdenv.isDarwin [ bzip2 ];
diff --git a/pkgs/development/libraries/libidn2/default.nix b/pkgs/development/libraries/libidn2/default.nix
index 8fcbe42650fc..43bbc13c8a4e 100644
--- a/pkgs/development/libraries/libidn2/default.nix
+++ b/pkgs/development/libraries/libidn2/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
   # Beware: non-bootstrap libidn2 is overridden by ./hack.nix
-  outputs = [ "bin" "dev" "out" "info" "devdoc" ];
+  outputs = [ "bin" "dev" "out" "info" "devdoc" "man" ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/development/libraries/libivykis/default.nix b/pkgs/development/libraries/libivykis/default.nix
index c5e0c55854e6..07a71f312bdc 100644
--- a/pkgs/development/libraries/libivykis/default.nix
+++ b/pkgs/development/libraries/libivykis/default.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation rec {
     sha256 = "0abi0rc3wnncvr68hy6rmzp96x6napd7fs1mff20dr8lb0jyvy3f";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook pkg-config ];
   buildInputs = [ file protobufc ];
 
diff --git a/pkgs/development/libraries/libmd/default.nix b/pkgs/development/libraries/libmd/default.nix
index bf156fb1c55d..402688bc06b6 100644
--- a/pkgs/development/libraries/libmd/default.nix
+++ b/pkgs/development/libraries/libmd/default.nix
@@ -12,12 +12,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-G9aqQidTE68xQcfPLluWTosf1IgCXK8vlx9DsAd2szI=";
   };
 
+  outputs = [ "out" "dev" "man" ];
+
+  nativeBuildInputs = [ autoreconfHook ];
+
   enableParallelBuilding = true;
 
   doCheck = true;
 
-  nativeBuildInputs = [ autoreconfHook ];
-
   meta = with lib; {
     homepage = "https://www.hadrons.org/software/libmd/";
     changelog = "https://archive.hadrons.org/software/libmd/libmd-${finalAttrs.version}.announce";
diff --git a/pkgs/development/libraries/libpcap/default.nix b/pkgs/development/libraries/libpcap/default.nix
index d1ea44b6ac2f..e4d207f5047a 100644
--- a/pkgs/development/libraries/libpcap/default.nix
+++ b/pkgs/development/libraries/libpcap/default.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
   pname = "libpcap";
   version = "1.10.4";
 
+  outputs = [ "out" "man" ];
+
   src = fetchurl {
     url = "https://www.tcpdump.org/release/${pname}-${version}.tar.gz";
     hash = "sha256-7RmgOD+tcuOtQ1/SOdfNgNZJFrhyaVUBWdIORxYOvl8=";
diff --git a/pkgs/development/libraries/libpipeline/default.nix b/pkgs/development/libraries/libpipeline/default.nix
index 3630980353a5..37623ae392ee 100644
--- a/pkgs/development/libraries/libpipeline/default.nix
+++ b/pkgs/development/libraries/libpipeline/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-uLRRlJiQIqeewTF/ZKKnWxVRsqVb6gb2dwTLKi5GkLA=";
   };
 
+  outputs = [ "out" "man" ];
+
   patches = lib.optionals stdenv.isDarwin [ ./fix-on-osx.patch ];
 
   meta = with lib; {
diff --git a/pkgs/development/libraries/librsync/default.nix b/pkgs/development/libraries/librsync/default.nix
index 5139c397de3a..2081a189271c 100644
--- a/pkgs/development/libraries/librsync/default.nix
+++ b/pkgs/development/libraries/librsync/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-fiOby8tOhv0KJ+ZwAWfh/ynqHlYC9kNqKfxNl3IhzR8=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [ perl zlib bzip2 popt ];
 
diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
index 067141883977..0d11ed667e04 100644
--- a/pkgs/development/libraries/libxcrypt/default.nix
+++ b/pkgs/development/libraries/libxcrypt/default.nix
@@ -15,10 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-5eH0yu4KAd4q7ibjE4gH1tPKK45nKHlm0f79ZeH9iUM=";
   };
 
-  outputs = [
-    "out"
-    "man"
-  ];
+  outputs = [ "out" "man" ];
 
   configureFlags = [
     "--enable-hashes=${enableHashes}"
diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
index dabba056b487..bf765c44cbae 100644
--- a/pkgs/development/libraries/polkit/default.nix
+++ b/pkgs/development/libraries/polkit/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
   pname = "polkit";
   version = "123";
 
-  outputs = [ "bin" "dev" "out" ]; # small man pages in $bin
+  outputs = [ "bin" "dev" "out" "man" ]; # small man pages in $bin
 
   # Tarballs do not contain subprojects.
   src = fetchFromGitLab {
diff --git a/pkgs/development/libraries/popt/default.nix b/pkgs/development/libraries/popt/default.nix
index fdccb4d09336..7e731d75e3d8 100644
--- a/pkgs/development/libraries/popt/default.nix
+++ b/pkgs/development/libraries/popt/default.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  outputs = [ "out" "man" ];
+
   doCheck = false; # fails
 
   meta = with lib; {
diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 5152f5d0e33c..2e4ab9e52753 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-zZwnhBt6WTLJiXZR4guGxwHddAVWmJsByllvz6PUmgo=";
   };
 
-  outputs = [ "bin" "dev" "out" ];
+  outputs = [ "bin" "dev" "out" "man" ];
   separateDebugInfo = stdenv.isLinux;
 
   buildInputs = [ zlib ] ++ lib.optionals interactive [ readline ncurses ];
diff --git a/pkgs/development/libraries/talloc/default.nix b/pkgs/development/libraries/talloc/default.nix
index 73cb8a65a162..c445bb23ea16 100644
--- a/pkgs/development/libraries/talloc/default.nix
+++ b/pkgs/development/libraries/talloc/default.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-hez55GXiD5j5lQpS6aQR4UMgvFVfolfYdpe356mx2KY=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [
     pkg-config
     python3
diff --git a/pkgs/development/libraries/ti-rpc/default.nix b/pkgs/development/libraries/ti-rpc/default.nix
index c12178d833de..c28412c8595b 100644
--- a/pkgs/development/libraries/ti-rpc/default.nix
+++ b/pkgs/development/libraries/ti-rpc/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     name = "${pname}-${version}.tar.gz";
   };
 
-  outputs = [ "out" "dev" ];
+  outputs = [ "out" "dev" "man" ];
 
   KRB5_CONFIG = "${libkrb5.dev}/bin/krb5-config";
   nativeBuildInputs = [ autoreconfHook ];
diff --git a/pkgs/development/libraries/xxHash/default.nix b/pkgs/development/libraries/xxHash/default.nix
index c78fc302afe4..d30fd2e7cbf9 100644
--- a/pkgs/development/libraries/xxHash/default.nix
+++ b/pkgs/development/libraries/xxHash/default.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-kofPs01jb189LUjYHHt+KxDifZQWl0Hm779711mvWtI=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [
     cmake
   ];
diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index 687fb3598444..605ee15f83ac 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   strictDeps = true;
-  outputs = [ "out" "dev" ]
+  outputs = [ "out" "dev" "man" ]
     ++ lib.optional splitStaticOutput "static";
   setOutputFlags = false;
   outputDoc = "dev"; # single tiny man3 page
diff --git a/pkgs/development/tools/misc/lsof/default.nix b/pkgs/development/tools/misc/lsof/default.nix
index eece4f972231..cad93b666b49 100644
--- a/pkgs/development/tools/misc/lsof/default.nix
+++ b/pkgs/development/tools/misc/lsof/default.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
     sed -i 's|lcurses|lncurses|g' Configure
   '';
 
+  outputs = [ "out" "man" ];
+
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ nukeReferences perl which ];
   buildInputs = [ ncurses ];
diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
index fc71c4aa4ea4..abf2bfaf2e98 100644
--- a/pkgs/development/tools/misc/patchelf/default.nix
+++ b/pkgs/development/tools/misc/patchelf/default.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-9ANtPuTY4ijewb7/8PbkbYpA6eVw4AaOOdd+YuLIvcI=";
   };
 
+  outputs = [ "out" "man" ];
+
   strictDeps = true;
 
   setupHook = [ ./setup-hook.sh ];
diff --git a/pkgs/development/tools/misc/patchelf/unstable.nix b/pkgs/development/tools/misc/patchelf/unstable.nix
index a4061855d997..355ee4fee18c 100644
--- a/pkgs/development/tools/misc/patchelf/unstable.nix
+++ b/pkgs/development/tools/misc/patchelf/unstable.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
       --replace "set-rpath-library.sh" ""
   '';
 
+  outputs = [ "out" "man" ];
+
   setupHook = [ ./setup-hook.sh ];
 
   nativeBuildInputs = [ autoreconfHook ];
diff --git a/pkgs/development/tools/misc/strace/default.nix b/pkgs/development/tools/misc/strace/default.nix
index d851aa217b5f..3ec488220515 100644
--- a/pkgs/development/tools/misc/strace/default.nix
+++ b/pkgs/development/tools/misc/strace/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-IJAgHho/8yhG9P5CHBFjsV9EC7OOMTVdCfgtOUmSKvc=";
   };
 
+  outputs = [ "out" "man" ];
+
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ perl ];
 
diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
index 99c1000f0e4c..80a8b6270971 100644
--- a/pkgs/os-specific/linux/apparmor/default.nix
+++ b/pkgs/os-specific/linux/apparmor/default.nix
@@ -116,7 +116,7 @@ let
       (lib.withFeature withPython "python")
     ];
 
-    outputs = [ "out" ] ++ lib.optional withPython "python";
+    outputs = [ "out" "man" ] ++ lib.optional withPython "python";
 
     postInstall = lib.optionalString withPython ''
       mkdir -p $python/lib
@@ -135,6 +135,8 @@ let
 
     src = apparmor-sources;
 
+    outputs = [ "out" "man" ];
+
     strictDeps = true;
 
     nativeBuildInputs = [ makeWrapper which python ];
@@ -192,6 +194,8 @@ let
 
     src = apparmor-sources;
 
+    outputs = [ "out" "man" ];
+
     nativeBuildInputs = [
       pkg-config
       libapparmor
@@ -220,6 +224,8 @@ let
 
     src = apparmor-sources;
 
+    outputs = [ "out" "man" ];
+
     nativeBuildInputs = [ bison flex which ];
 
     buildInputs = [ libapparmor ];
diff --git a/pkgs/os-specific/linux/bridge-utils/default.nix b/pkgs/os-specific/linux/bridge-utils/default.nix
index a03cb12727ce..2117686f0b30 100644
--- a/pkgs/os-specific/linux/bridge-utils/default.nix
+++ b/pkgs/os-specific/linux/bridge-utils/default.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook ];
 
   meta = {
diff --git a/pkgs/os-specific/linux/cifs-utils/default.nix b/pkgs/os-specific/linux/cifs-utils/default.nix
index cae7901386d1..831d74152058 100644
--- a/pkgs/os-specific/linux/cifs-utils/default.nix
+++ b/pkgs/os-specific/linux/cifs-utils/default.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-De+quFvT6kb/xFq0H7DQrVTQWuLPqn5QPehtTxK8gWE=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook docutils pkg-config ];
 
   buildInputs = [ libkrb5 keyutils pam talloc python3 ];
diff --git a/pkgs/os-specific/linux/cpufrequtils/default.nix b/pkgs/os-specific/linux/cpufrequtils/default.nix
index f62d8463714e..ecf1894d3662 100644
--- a/pkgs/os-specific/linux/cpufrequtils/default.nix
+++ b/pkgs/os-specific/linux/cpufrequtils/default.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
       -i Makefile
   '';
 
+  outputs = [ "out" "man" ];
+
   buildInputs = [ stdenv.cc.libc.linuxHeaders libtool gettext ];
 
   meta = with lib; {
diff --git a/pkgs/os-specific/linux/dmidecode/default.nix b/pkgs/os-specific/linux/dmidecode/default.nix
index f09dec758f74..d5a459d66632 100644
--- a/pkgs/os-specific/linux/dmidecode/default.nix
+++ b/pkgs/os-specific/linux/dmidecode/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-eddnNe6OJRluKnIpZM+Wg/WglYFQNTeISyVrATicwHM=";
   };
 
+  outputs = [ "out" "man" ];
+
   makeFlags = [
     "prefix=$(out)"
     "CC=${stdenv.cc.targetPrefix}cc"
diff --git a/pkgs/os-specific/linux/dmraid/default.nix b/pkgs/os-specific/linux/dmraid/default.nix
index fa26f38941b9..7a3cd0b19ded 100644
--- a/pkgs/os-specific/linux/dmraid/default.nix
+++ b/pkgs/os-specific/linux/dmraid/default.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation rec {
     NIX_CFLAGS_COMPILE+=" -D_GNU_SOURCE"
   '';
 
+  outputs = [ "out" "man" ];
+
   preConfigure = "cd */";
 
   buildInputs = [ lvm2 ];
diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
index f4b8bfc5661a..36927f1cdd82 100644
--- a/pkgs/os-specific/linux/fuse/common.nix
+++ b/pkgs/os-specific/linux/fuse/common.nix
@@ -43,7 +43,7 @@ in stdenv.mkDerivation rec {
     then [ meson ninja pkg-config ]
     else [ autoreconfHook gettext ];
 
-  outputs = [ "out" ] ++ lib.optional isFuse3 "common";
+  outputs = [ "out" "man" ] ++ lib.optional isFuse3 "common";
 
   mesonFlags = lib.optionals isFuse3 [
     "-Dudevrulesdir=/udev/rules.d"
@@ -65,8 +65,8 @@ in stdenv.mkDerivation rec {
     '' + (if isFuse3 then ''
       # The configure phase will delete these files (temporary workaround for
       # ./fuse3-install_man.patch)
-      install -D -m444 doc/fusermount3.1 $out/share/man/man1/fusermount3.1
-      install -D -m444 doc/mount.fuse3.8 $out/share/man/man8/mount.fuse3.8
+      install -D -m444 doc/fusermount3.1 $man/share/man/man1/fusermount3.1
+      install -D -m444 doc/mount.fuse3.8 $man/share/man/man8/mount.fuse3.8
     '' else ''
       substituteInPlace util/mount.fuse.c --replace '"su"' '"${shadow.su}/bin/su"'
       sed -e 's@CONFIG_RPATH=/usr/share/gettext/config.rpath@CONFIG_RPATH=${gettext}/share/gettext/config.rpath@' -i makeconf.sh
diff --git a/pkgs/os-specific/linux/hdparm/default.nix b/pkgs/os-specific/linux/hdparm/default.nix
index 3e23e3a7da7b..f4a249d91d01 100644
--- a/pkgs/os-specific/linux/hdparm/default.nix
+++ b/pkgs/os-specific/linux/hdparm/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-0Ukp+RDQYJMucX6TgkJdR8LnFEI1pTcT1VqU995TWks=";
   };
 
+  outputs = [ "out" "man" ];
+
   makeFlags = [
     "sbindir=${placeholder "out"}/sbin"
     "manprefix=${placeholder "out"}"
diff --git a/pkgs/os-specific/linux/iproute/default.nix b/pkgs/os-specific/linux/iproute/default.nix
index 03eb1959c9b2..839b60943123 100644
--- a/pkgs/os-specific/linux/iproute/default.nix
+++ b/pkgs/os-specific/linux/iproute/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
       --replace "CC := gcc" "CC ?= $CC"
   '';
 
-  outputs = [ "out" "dev" ];
+  outputs = [ "out" "dev" "man" ];
 
   makeFlags = [
     "PREFIX=$(out)"
diff --git a/pkgs/os-specific/linux/iputils/default.nix b/pkgs/os-specific/linux/iputils/default.nix
index 75d706b63f95..0159b9c646a9 100644
--- a/pkgs/os-specific/linux/iputils/default.nix
+++ b/pkgs/os-specific/linux/iputils/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-sERY8ZKuXiY85cXdNWOm4byiNU7mOVIeA55dgQJHdoE=";
   };
 
-  outputs = [ "out" "apparmor" ];
+  outputs = [ "out" "apparmor" "man" ];
 
   # We don't have the required permissions inside the build sandbox:
   # /build/source/build/ping/ping: socket: Operation not permitted
diff --git a/pkgs/os-specific/linux/iw/default.nix b/pkgs/os-specific/linux/iw/default.nix
index bf7cb025bc1c..6d1350258e01 100644
--- a/pkgs/os-specific/linux/iw/default.nix
+++ b/pkgs/os-specific/linux/iw/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-8We76UfdU7uevAwdzvXbatc6wdYITyxvk3bFw2DMTU4=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libnl ];
 
diff --git a/pkgs/os-specific/linux/kbd/default.nix b/pkgs/os-specific/linux/kbd/default.nix
index badb02aaec5a..c41062f433ba 100644
--- a/pkgs/os-specific/linux/kbd/default.nix
+++ b/pkgs/os-specific/linux/kbd/default.nix
@@ -24,10 +24,6 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-UZ+NCHrsyn4KM80IS++SwGbrGXMWZmU9zHDJ1xqkCSY=";
   };
 
-  # vlock is moved into its own output, since it depends on pam. This
-  # reduces closure size for most use cases.
-  outputs = [ "out" "vlock" "dev" ];
-
   configureFlags = [
     "--enable-optional-progs"
     "--enable-libkeymap"
@@ -73,6 +69,10 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  # vlock is moved into its own output, since it depends on pam. This
+  # reduces closure size for most use cases.
+  outputs = [ "out" "vlock" "dev" "man" ];
+
   buildInputs = [ check pam ];
   NIX_LDFLAGS = lib.optional stdenv.hostPlatform.isStatic "-laudit";
   nativeBuildInputs = [ autoreconfHook pkg-config flex ];
diff --git a/pkgs/os-specific/linux/kexec-tools/default.nix b/pkgs/os-specific/linux/kexec-tools/default.nix
index c62f9047fc60..c0a1376784bc 100644
--- a/pkgs/os-specific/linux/kexec-tools/default.nix
+++ b/pkgs/os-specific/linux/kexec-tools/default.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  outputs = [ "out" "man" ];
+
   hardeningDisable = [ "format" "pic" "relro" "pie" ];
 
   # Prevent kexec-tools from using uname to detect target, which is wrong in
diff --git a/pkgs/os-specific/linux/kmod/default.nix b/pkgs/os-specific/linux/kmod/default.nix
index 3f971e7a6edb..2d23277d74e6 100644
--- a/pkgs/os-specific/linux/kmod/default.nix
+++ b/pkgs/os-specific/linux/kmod/default.nix
@@ -24,7 +24,7 @@ in stdenv.mkDerivation rec {
     hash = "sha256-FNR015/AoYBbi7Eb1M2TXH3yxUuddKICCu+ot10CdeQ=";
   };
 
-  outputs = [ "out" "dev" "lib" ] ++ lib.optional withDevdoc "devdoc";
+  outputs = [ "out" "dev" "lib" "man" ] ++ lib.optional withDevdoc "devdoc";
 
   strictDeps = true;
   nativeBuildInputs = [
diff --git a/pkgs/os-specific/linux/lksctp-tools/default.nix b/pkgs/os-specific/linux/lksctp-tools/default.nix
index 24915143fbd0..4cda0583ee36 100644
--- a/pkgs/os-specific/linux/lksctp-tools/default.nix
+++ b/pkgs/os-specific/linux/lksctp-tools/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "05da6c2v3acc18ndvmkrag6x5lf914b7s0xkkr6wkvrbvd621sqs";
   };
 
+  outputs = [ "out" "man" ];
+
   meta = with lib; {
     description = "Linux Kernel Stream Control Transmission Protocol Tools";
     homepage = "https://lksctp.sourceforge.net/";
diff --git a/pkgs/os-specific/linux/lm-sensors/default.nix b/pkgs/os-specific/linux/lm-sensors/default.nix
index 9b37b7c7e63e..1487100bbb18 100644
--- a/pkgs/os-specific/linux/lm-sensors/default.nix
+++ b/pkgs/os-specific/linux/lm-sensors/default.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation rec {
     substituteInPlace prog/sensors/Module.mk --replace 'lib/$(LIBSHBASENAME)' ""
   '';
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ bison flex which ];
   # bash is required for correctly replacing the shebangs in all tools for cross-compilation.
   buildInputs = [ bash perl ]
diff --git a/pkgs/os-specific/linux/mdadm/default.nix b/pkgs/os-specific/linux/mdadm/default.nix
index e7aa16d3dd39..451351fb0b9c 100644
--- a/pkgs/os-specific/linux/mdadm/default.nix
+++ b/pkgs/os-specific/linux/mdadm/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
 
   patches = [ ./no-self-references.patch ];
 
+  outputs = [ "out" "man" ];
+
   makeFlags = [
     "NIXOS=1" "INSTALL=install" "BINDIR=$(out)/sbin"
     "SYSTEMD_DIR=$(out)/lib/systemd/system"
diff --git a/pkgs/os-specific/linux/net-tools/default.nix b/pkgs/os-specific/linux/net-tools/default.nix
index bedeaadc294e..4f7337025f5a 100644
--- a/pkgs/os-specific/linux/net-tools/default.nix
+++ b/pkgs/os-specific/linux/net-tools/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-smJDWlJB6Jv6UcPKvVEzdTlS96e3uT8y4Iy52W9YDWk=";
   };
 
+  outputs = [ "out" "man" ];
+
   preBuild =
     ''
       cp ${./config.h} config.h
diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
index 3680cd43efb7..4dde0c372f27 100644
--- a/pkgs/os-specific/linux/nftables/default.nix
+++ b/pkgs/os-specific/linux/nftables/default.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-o8MEzZugYSOe4EdPmvuTipu5nYm5YCRvZvDDoKheFM0=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config bison flex
diff --git a/pkgs/os-specific/linux/procps-ng/default.nix b/pkgs/os-specific/linux/procps-ng/default.nix
index e4d245fdc7ce..671bf1687deb 100644
--- a/pkgs/os-specific/linux/procps-ng/default.nix
+++ b/pkgs/os-specific/linux/procps-ng/default.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  outputs = [ "out" "man" ];
+
   buildInputs = [ ncurses ]
     ++ lib.optional withSystemd systemd;
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/os-specific/linux/sdparm/default.nix b/pkgs/os-specific/linux/sdparm/default.nix
index a9137b18f39d..23dae4570885 100644
--- a/pkgs/os-specific/linux/sdparm/default.nix
+++ b/pkgs/os-specific/linux/sdparm/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-xMnvr9vrZi4vlxJwfsSQkyvU0BC7ESmueplSZUburb4=";
   };
 
+  outputs = [ "out" "man" ];
+
   meta = with lib; {
     homepage = "http://sg.danny.cz/sg/sdparm.html";
     description = "A utility to access SCSI device parameters";
diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
index f5153eb5abc9..067fd74781de 100644
--- a/pkgs/os-specific/linux/syslinux/default.nix
+++ b/pkgs/os-specific/linux/syslinux/default.nix
@@ -80,6 +80,8 @@ stdenv.mkDerivation {
     touch gnu-efi/inc/ia32/gnu/stubs-32.h
   '';
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [
     nasm
     perl
diff --git a/pkgs/os-specific/linux/sysstat/default.nix b/pkgs/os-specific/linux/sysstat/default.nix
index 303935d8adb4..243028f20e45 100644
--- a/pkgs/os-specific/linux/sysstat/default.nix
+++ b/pkgs/os-specific/linux/sysstat/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-ELmSzWnJ8vGwGPwY/5MFp/2gQhMXMjNG4bHtCplfQSc=";
   };
 
+  outputs = [ "out" "man" ];
+
   buildInputs = [ gettext ];
 
   preConfigure = ''
diff --git a/pkgs/os-specific/linux/wireless-tools/default.nix b/pkgs/os-specific/linux/wireless-tools/default.nix
index e95506461a4b..178f20337d79 100644
--- a/pkgs/os-specific/linux/wireless-tools/default.nix
+++ b/pkgs/os-specific/linux/wireless-tools/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "0qscyd44jmhs4k32ggp107hlym1pcyjzihiai48xs7xzib4wbndb";
   };
 
+  outputs = [ "out" "man" ];
+
   makeFlags = [
     "PREFIX=${placeholder "out"}"
     "CC:=$(CC)"
diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
index 621cd5d79a27..91cdcce05c67 100644
--- a/pkgs/os-specific/linux/wpa_supplicant/default.nix
+++ b/pkgs/os-specific/linux/wpa_supplicant/default.nix
@@ -104,6 +104,8 @@ stdenv.mkDerivation rec {
       ${optionalString withPcsclite "-I${lib.getDev pcsclite}/include/PCSC/"}"
   '';
 
+  outputs = [ "out" "man" ];
+
   buildInputs = [ openssl libnl ]
     ++ optional dbusSupport dbus
     ++ optional withReadline readline
diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index 566af6950d48..d303f8aa1c25 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -196,7 +196,9 @@ let
       done
     '';
 
-    outputs = [ "out" ] ++ optionals buildUser [ "dev" ];
+    outputs = [ "out" ]
+      ++ optional buildUser "dev"
+      ++ optional (!buildKernel) "man";
 
     passthru = {
       inherit enableMail latestCompatibleLinuxPackages kernelModuleAttribute;
diff --git a/pkgs/servers/gpm/default.nix b/pkgs/servers/gpm/default.nix
index 1c083b8d2156..44978dbacd7e 100644
--- a/pkgs/servers/gpm/default.nix
+++ b/pkgs/servers/gpm/default.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
     substituteInPlace src/prog/gpm-root.y --replace __sigemptyset sigemptyset
   '';
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ automake autoconf libtool flex bison texinfo ];
   buildInputs = [ ncurses ];
 
diff --git a/pkgs/servers/sql/mariadb/connector-c/default.nix b/pkgs/servers/sql/mariadb/connector-c/default.nix
index be4af113c1d9..76db9bd1fc3e 100644
--- a/pkgs/servers/sql/mariadb/connector-c/default.nix
+++ b/pkgs/servers/sql/mariadb/connector-c/default.nix
@@ -20,7 +20,7 @@ in stdenv.mkDerivation {
     inherit hash;
   };
 
-  outputs = [ "out" "dev" ];
+  outputs = [ "out" "dev" "man" ];
 
   cmakeFlags = [
     "-DMARIADB_UNIX_ADDR=/run/mysqld/mysqld.sock"
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index b3aac93d89cb..59b6a76f8cf4 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -172,7 +172,7 @@ self: super:
   });
 
   libXau = super.libXau.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
+    outputs = [ "out" "dev" "man" ];
     propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.xorgproto ];
   });
 
@@ -184,6 +184,7 @@ self: super:
   });
 
   libXtst = super.libXtst.overrideAttrs (attrs: {
+    outputs = [ "out" "man" ];
     meta = attrs.meta // {
       pkgConfigModules = [ "xtst" ];
     };
@@ -197,19 +198,22 @@ self: super:
   });
 
   libXxf86vm = super.libXxf86vm.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
+    outputs = [ "out" "dev" "man" ];
     configureFlags = attrs.configureFlags or []
       ++ malloc0ReturnsNullCrossFlag;
   });
   libXxf86dga = super.libXxf86dga.overrideAttrs (attrs: {
+    outputs = [ "out" "man" ];
     configureFlags = attrs.configureFlags or []
       ++ malloc0ReturnsNullCrossFlag;
   });
   libXxf86misc = super.libXxf86misc.overrideAttrs (attrs: {
+    outputs = [ "out" "man" ];
     configureFlags = attrs.configureFlags or []
       ++ malloc0ReturnsNullCrossFlag;
   });
   libdmx = super.libdmx.overrideAttrs (attrs: {
+    outputs = [ "out" "man" ];
     configureFlags = attrs.configureFlags or []
       ++ malloc0ReturnsNullCrossFlag;
   });
@@ -225,6 +229,7 @@ self: super:
   listres = addMainProgram super.listres { };
 
   xdpyinfo = super.xdpyinfo.overrideAttrs (attrs: {
+    outputs = [ "out" "man" ];
     configureFlags = attrs.configureFlags or []
       ++ malloc0ReturnsNullCrossFlag;
     preConfigure = attrs.preConfigure or ""
@@ -277,7 +282,7 @@ self: super:
   });
 
   libXcomposite = super.libXcomposite.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
+    outputs = [ "out" "dev" "man" ];
     propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.libXfixes ];
   });
 
@@ -329,7 +334,7 @@ self: super:
   });
 
   libXinerama = super.libXinerama.overrideAttrs (attrs: {
-    outputs = [ "out" "dev" ];
+    outputs = [ "out" "dev" "man" ];
     configureFlags = attrs.configureFlags or []
       ++ malloc0ReturnsNullCrossFlag;
   });
@@ -922,6 +927,7 @@ self: super:
   });
 
   xauth = super.xauth.overrideAttrs (attrs: {
+    outputs = [ "out" "man" ];
     doCheck = false; # fails
     preConfigure = attrs.preConfigure or ""
     # missing transitive dependencies
@@ -1056,6 +1062,7 @@ self: super:
   });
 
   xpr = addMainProgram super.xpr { };
+
   xprop = addMainProgram super.xprop { };
 
   xrdb = super.xrdb.overrideAttrs (attrs: {
diff --git a/pkgs/tools/archivers/cpio/default.nix b/pkgs/tools/archivers/cpio/default.nix
index 5b65a580fa67..8b2a88af1ac5 100644
--- a/pkgs/tools/archivers/cpio/default.nix
+++ b/pkgs/tools/archivers/cpio/default.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-k3YQuXwymh7JJoVT+3gAN7z/8Nz/6XJevE/ZwaqQdds=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook ];
 
   separateDebugInfo = true;
diff --git a/pkgs/tools/archivers/gnutar/default.nix b/pkgs/tools/archivers/gnutar/default.nix
index 331d977147b2..9598ea114e0d 100644
--- a/pkgs/tools/archivers/gnutar/default.nix
+++ b/pkgs/tools/archivers/gnutar/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     substituteInPlace src/system.c --replace '_(' 'N_('
   '';
 
-  outputs = [ "out" "info" ];
+  outputs = [ "out" "info" "man" ];
 
   nativeBuildInputs = lib.optional stdenv.isDarwin autoreconfHook;
   # Add libintl on Darwin specifically as it fails to link (or skip)
diff --git a/pkgs/tools/archivers/unzip/default.nix b/pkgs/tools/archivers/unzip/default.nix
index 9860817cf3e1..6f1e46b564cc 100644
--- a/pkgs/tools/archivers/unzip/default.nix
+++ b/pkgs/tools/archivers/unzip/default.nix
@@ -70,6 +70,7 @@ stdenv.mkDerivation rec {
       sha256 = "67ab260ae6adf8e7c5eda2d1d7846929b43562943ec4aff629bd7018954058b1";
     });
 
+  outputs = [ "out" "man" ];
 
   nativeBuildInputs = [ bzip2 ];
   buildInputs = [ bzip2 ] ++ lib.optional enableNLS libnatspec;
diff --git a/pkgs/tools/archivers/zip/default.nix b/pkgs/tools/archivers/zip/default.nix
index 1d75040c7784..85673ab81b89 100644
--- a/pkgs/tools/archivers/zip/default.nix
+++ b/pkgs/tools/archivers/zip/default.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
     substituteInPlace unix/Makefile --replace 'CC = cc' ""
   '';
 
+  outputs = [ "out" "man" ];
+
   hardeningDisable = [ "format" ];
 
   makefile = "unix/Makefile";
diff --git a/pkgs/tools/backup/dar/default.nix b/pkgs/tools/backup/dar/default.nix
index 96eeeb39a9cb..c1b9a3ba8ece 100644
--- a/pkgs/tools/backup/dar/default.nix
+++ b/pkgs/tools/backup/dar/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-d88BwbovhbAn72y5pVd4No+hVydXbtZYHZpdtpo4RGY=";
   };
 
-  outputs = [ "out" "dev" ];
+  outputs = [ "out" "dev" "man" ];
 
   nativeBuildInputs = [ which ];
 
diff --git a/pkgs/tools/compression/brotli/default.nix b/pkgs/tools/compression/brotli/default.nix
index 60429f435ec6..9ee8d316efc8 100644
--- a/pkgs/tools/compression/brotli/default.nix
+++ b/pkgs/tools/compression/brotli/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = lib.optional staticOnly "-DBUILD_SHARED_LIBS=OFF";
 
-  outputs = [ "out" "dev" "lib" ];
+  outputs = [ "out" "dev" "lib" "man" ];
 
   doCheck = true;
 
diff --git a/pkgs/tools/compression/lz4/default.nix b/pkgs/tools/compression/lz4/default.nix
index f745f4f091ab..3ad764e0c753 100644
--- a/pkgs/tools/compression/lz4/default.nix
+++ b/pkgs/tools/compression/lz4/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   ];
 
   # TODO(@Ericson2314): Separate binaries and libraries
-  outputs = [ "bin" "out" "dev" ];
+  outputs = [ "bin" "out" "dev" "man" ];
 
   buildInputs = lib.optional doCheck valgrind;
 
diff --git a/pkgs/tools/filesystems/bcache-tools/default.nix b/pkgs/tools/filesystems/bcache-tools/default.nix
index 58f6a05992e9..c76538bcac48 100644
--- a/pkgs/tools/filesystems/bcache-tools/default.nix
+++ b/pkgs/tools/filesystems/bcache-tools/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-Ors2xXRrVTf8Cq3BYnSVSfJy/nyGjT5BGLSNpxOcHR4=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ util-linux ];
 
diff --git a/pkgs/tools/filesystems/btrfs-progs/default.nix b/pkgs/tools/filesystems/btrfs-progs/default.nix
index 6f154f7aeeca..22337cd9ab17 100644
--- a/pkgs/tools/filesystems/btrfs-progs/default.nix
+++ b/pkgs/tools/filesystems/btrfs-progs/default.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-JNx7l08KV7oOyoD5dEC4QN+oWw8cssAb39l2WaSAsgA=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [
     pkg-config
   ] ++ [
diff --git a/pkgs/tools/filesystems/dosfstools/default.nix b/pkgs/tools/filesystems/dosfstools/default.nix
index eda54d341f9a..885ba07733b8 100644
--- a/pkgs/tools/filesystems/dosfstools/default.nix
+++ b/pkgs/tools/filesystems/dosfstools/default.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook pkg-config ]
     ++ lib.optional stdenv.isDarwin libiconv;
 
diff --git a/pkgs/tools/filesystems/exfat/default.nix b/pkgs/tools/filesystems/exfat/default.nix
index 831f19c68f68..894aece35b41 100644
--- a/pkgs/tools/filesystems/exfat/default.nix
+++ b/pkgs/tools/filesystems/exfat/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-5m8fiItEOO6piR132Gxq6SHOPN1rAFTuTVE+UI0V00k=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook pkg-config ];
   buildInputs = [ fuse ];
 
diff --git a/pkgs/tools/filesystems/f2fs-tools/default.nix b/pkgs/tools/filesystems/f2fs-tools/default.nix
index 811adfadb55b..2da2eefe7af3 100644
--- a/pkgs/tools/filesystems/f2fs-tools/default.nix
+++ b/pkgs/tools/filesystems/f2fs-tools/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-zNG1F//+BTBzlEc6qNVixyuCB6PMZD5Kf8pVK0ePYiA=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook pkg-config ];
   buildInputs = [ libselinux libuuid ];
 
diff --git a/pkgs/tools/filesystems/fuse-overlayfs/default.nix b/pkgs/tools/filesystems/fuse-overlayfs/default.nix
index 6afbda9f27cd..f7038706b547 100644
--- a/pkgs/tools/filesystems/fuse-overlayfs/default.nix
+++ b/pkgs/tools/filesystems/fuse-overlayfs/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-ngpC1KtUsIJOfpJ9dSqZn9XhKkJSpp2/6RBz/RlZ+A0=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook pkg-config ];
 
   buildInputs = [ fuse3 ];
diff --git a/pkgs/tools/filesystems/gpart/default.nix b/pkgs/tools/filesystems/gpart/default.nix
index a8466d3462e8..def41451add9 100644
--- a/pkgs/tools/filesystems/gpart/default.nix
+++ b/pkgs/tools/filesystems/gpart/default.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
     owner = "baruch";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/tools/filesystems/jfsutils/default.nix b/pkgs/tools/filesystems/jfsutils/default.nix
index 0ddd6cfd4dad..c39b58d70390 100644
--- a/pkgs/tools/filesystems/jfsutils/default.nix
+++ b/pkgs/tools/filesystems/jfsutils/default.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ libuuid ];
 
diff --git a/pkgs/tools/filesystems/mtools/default.nix b/pkgs/tools/filesystems/mtools/default.nix
index 9045699e2e32..0cd3b9ef1f1d 100644
--- a/pkgs/tools/filesystems/mtools/default.nix
+++ b/pkgs/tools/filesystems/mtools/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
 
   patches = lib.optional stdenv.isDarwin ./UNUSED-darwin.patch;
 
+  outputs = [ "out" "man" ];
+
   # fails to find X on darwin
   configureFlags = lib.optional stdenv.isDarwin "--without-x";
 
diff --git a/pkgs/tools/filesystems/nilfs-utils/default.nix b/pkgs/tools/filesystems/nilfs-utils/default.nix
index 5f3b5e534ca3..7cfee475426b 100644
--- a/pkgs/tools/filesystems/nilfs-utils/default.nix
+++ b/pkgs/tools/filesystems/nilfs-utils/default.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-XqViUvPj2BHO3bGs9xBO3VpRq9XqnwBptHvMwBOntqo=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook ];
 
   buildInputs = [ libuuid libselinux ];
diff --git a/pkgs/tools/filesystems/reiserfsprogs/default.nix b/pkgs/tools/filesystems/reiserfsprogs/default.nix
index a3dd60635350..63e5d3e6db6f 100644
--- a/pkgs/tools/filesystems/reiserfsprogs/default.nix
+++ b/pkgs/tools/filesystems/reiserfsprogs/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-DpW2f6d0ajwtWRRem5wv60pr5ShT6DtJexgurlCOYuM=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ libuuid e2fsprogs acl ];
 
diff --git a/pkgs/tools/filesystems/sshfs-fuse/common.nix b/pkgs/tools/filesystems/sshfs-fuse/common.nix
index 932c7693dc88..97a813f7df84 100644
--- a/pkgs/tools/filesystems/sshfs-fuse/common.nix
+++ b/pkgs/tools/filesystems/sshfs-fuse/common.nix
@@ -22,6 +22,8 @@ in stdenv.mkDerivation rec {
 
   inherit patches;
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ meson pkg-config ninja docutils makeWrapper ];
   buildInputs = [ fuse glib ];
   nativeCheckInputs = [ which python3Packages.pytest ];
diff --git a/pkgs/tools/filesystems/xfsprogs/default.nix b/pkgs/tools/filesystems/xfsprogs/default.nix
index c8c80e5ff777..6c67a85daf92 100644
--- a/pkgs/tools/filesystems/xfsprogs/default.nix
+++ b/pkgs/tools/filesystems/xfsprogs/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-wxhoQYv79Jo6nEf8cM3/3p2W9P8AUb0EoIgeZlRkgQQ=";
   };
 
-  outputs = [ "bin" "dev" "out" "doc" ];
+  outputs = [ "bin" "dev" "out" "doc" "man" ];
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [
diff --git a/pkgs/tools/misc/abduco/default.nix b/pkgs/tools/misc/abduco/default.nix
index 011f186bbbe2..65835b91e83a 100644
--- a/pkgs/tools/misc/abduco/default.nix
+++ b/pkgs/tools/misc/abduco/default.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation {
     hash = "sha256-o7SPK/G31cW/rrLwV3UJOTq6EBHl6AEE/GdeKGlHdyg=";
   };
 
+  outputs = [ "out" "man" ];
+
   preBuild = lib.optionalString (conf != null)
     "cp ${writeText "config.def.h" conf} config.def.h";
 
diff --git a/pkgs/tools/misc/bc/default.nix b/pkgs/tools/misc/bc/default.nix
index e788fc53875f..6d503c175f3d 100644
--- a/pkgs/tools/misc/bc/default.nix
+++ b/pkgs/tools/misc/bc/default.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation rec {
     sha256 = "62adfca89b0a1c0164c2cdca59ca210c1d44c3ffc46daf9931cf4942664cb02a";
   };
 
+  outputs = [ "out" "man" ];
+
   configureFlags = [ "--with-readline" ];
 
   # As of 1.07 cross-compilation is quite complicated as the build system wants
diff --git a/pkgs/tools/misc/ccze/default.nix b/pkgs/tools/misc/ccze/default.nix
index 4946fd64d89d..9859978943c8 100644
--- a/pkgs/tools/misc/ccze/default.nix
+++ b/pkgs/tools/misc/ccze/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-LVwmbrq78mZcAEuAqjXTqLE5we83H9mcMPtxQx2Tn/c=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoconf ];
 
   buildInputs = [ ncurses pcre ];
diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index 24e25e584d4b..ad7a48da5832 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -81,7 +81,8 @@ stdenv.mkDerivation rec {
     sed '2i echo Skipping cut huge range test && exit 77' -i ./tests/cut/cut-huge-range.sh
   '');
 
-  outputs = [ "out" "info" ];
+  outputs = [ "out" "info" ] ++ optional (!minimal) "man";
+
   separateDebugInfo = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/tools/misc/dvtm/dvtm.nix b/pkgs/tools/misc/dvtm/dvtm.nix
index feb9c7a92f82..8551a06d2353 100644
--- a/pkgs/tools/misc/dvtm/dvtm.nix
+++ b/pkgs/tools/misc/dvtm/dvtm.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation {
     cp ${builtins.toFile "config.h" customConfig} ./config.h
   '';
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ ncurses ];
   buildInputs = [ ncurses ];
 
diff --git a/pkgs/tools/misc/ethtool/default.nix b/pkgs/tools/misc/ethtool/default.nix
index eb1911170beb..40c76dfa9867 100644
--- a/pkgs/tools/misc/ethtool/default.nix
+++ b/pkgs/tools/misc/ethtool/default.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [
     pkg-config
   ];
diff --git a/pkgs/tools/misc/findutils/default.nix b/pkgs/tools/misc/findutils/default.nix
index b37eaeaea1be..57b98787cc63 100644
--- a/pkgs/tools/misc/findutils/default.nix
+++ b/pkgs/tools/misc/findutils/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     && (stdenv.hostPlatform.libc != "musl")
     && stdenv.hostPlatform == stdenv.buildPlatform;
 
-  outputs = [ "out" "info" "locate"];
+  outputs = [ "out" "info" "locate" "man" ];
 
   configureFlags = [
     # "sort" need not be on the PATH as a run-time dep, so we need to tell
diff --git a/pkgs/tools/misc/grc/default.nix b/pkgs/tools/misc/grc/default.nix
index e8f4282fb193..71bf671b2ae5 100644
--- a/pkgs/tools/misc/grc/default.nix
+++ b/pkgs/tools/misc/grc/default.nix
@@ -27,6 +27,8 @@ buildPythonApplication rec {
       --replace "^([/\w\.]+\/)" "^([/\w\.\-]+\/)"
   '';
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   installPhase = ''
diff --git a/pkgs/tools/misc/lnav/default.nix b/pkgs/tools/misc/lnav/default.nix
index ffaea930b5d3..10715c696560 100644
--- a/pkgs/tools/misc/lnav/default.nix
+++ b/pkgs/tools/misc/lnav/default.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  outputs = [ "out" "man" ];
+
   strictDeps = true;
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [
diff --git a/pkgs/tools/misc/most/default.nix b/pkgs/tools/misc/most/default.nix
index 87280b9f295e..636e65bbfea6 100644
--- a/pkgs/tools/misc/most/default.nix
+++ b/pkgs/tools/misc/most/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-lFWuuPgm+oOFyFDcIr8PIs+QabPDQj+6S/LG9iJtmQM=";
   };
 
-  outputs = [ "out" "doc" ];
+  outputs = [ "out" "doc" "man" ];
 
   makeFlags = [
     "DOC_DIR=${placeholder "doc"}/share/doc/most"
diff --git a/pkgs/tools/misc/ms-sys/default.nix b/pkgs/tools/misc/ms-sys/default.nix
index 5d736952d232..c971853edcfa 100644
--- a/pkgs/tools/misc/ms-sys/default.nix
+++ b/pkgs/tools/misc/ms-sys/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
   # TODO: Remove with next release, see https://sourceforge.net/p/ms-sys/patches/8/
   patches = [ ./manpages-without-build-timestamps.patch ];
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ gettext ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/tools/misc/riemann-c-client/default.nix b/pkgs/tools/misc/riemann-c-client/default.nix
index 7c744935064f..5bba46ee5371 100644
--- a/pkgs/tools/misc/riemann-c-client/default.nix
+++ b/pkgs/tools/misc/riemann-c-client/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-FIhTT57g2uZBaH3EPNxNUNJn9n+0ZOhI6WMyF+xIr/Q=";
   };
 
-  outputs = [ "bin" "dev" "out" ];
+  outputs = [ "bin" "dev" "out" "man" ];
 
   nativeBuildInputs = [ autoreconfHook check pkg-config ];
   buildInputs = [ file protobufc ]
diff --git a/pkgs/tools/misc/screen/default.nix b/pkgs/tools/misc/screen/default.nix
index 9d6d302634f8..aa6a28538169 100644
--- a/pkgs/tools/misc/screen/default.nix
+++ b/pkgs/tools/misc/screen/default.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation rec {
     "--enable-rxvt_osc"
   ];
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [
     autoreconfHook
   ];
diff --git a/pkgs/tools/misc/screenfetch/default.nix b/pkgs/tools/misc/screenfetch/default.nix
index e3ad0e5c51c8..c1bb2cf2ac30 100644
--- a/pkgs/tools/misc/screenfetch/default.nix
+++ b/pkgs/tools/misc/screenfetch/default.nix
@@ -29,11 +29,13 @@ in stdenv.mkDerivation rec {
     sha256 = "04l8aqr474pb115nagn9f6y48jw92n1qfszgw7dbhgl4mpn95lcr";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
     install -Dm 0755 screenfetch-dev $out/bin/screenfetch
-    install -Dm 0644 screenfetch.1 $out/share/man/man1/screenfetch.1
+    install -Dm 0644 screenfetch.1 $man/share/man/man1/screenfetch.1
     install -Dm 0644 -t $out/share/doc/screenfetch CHANGELOG COPYING README.mkdn TODO
 
     # Fix all of the dependencies of screenfetch
diff --git a/pkgs/tools/misc/thin-provisioning-tools/default.nix b/pkgs/tools/misc/thin-provisioning-tools/default.nix
index bff6c9c96887..22034694a7c7 100644
--- a/pkgs/tools/misc/thin-provisioning-tools/default.nix
+++ b/pkgs/tools/misc/thin-provisioning-tools/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
     sha256 = "1iwg04rhmdhijmlk5hfl8wvv83115lzb65if6cc1glkkfva8jfjp";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook ];
 
   buildInputs = [ expat libaio boost ];
diff --git a/pkgs/tools/networking/dhcpcd/default.nix b/pkgs/tools/networking/dhcpcd/default.nix
index 158097d7c166..d7c9db94d58c 100644
--- a/pkgs/tools/networking/dhcpcd/default.nix
+++ b/pkgs/tools/networking/dhcpcd/default.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-tNC5XCA8dShaTIff15mQz8v+YK9sZkRNLCX5qnlpxx4=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     udev
diff --git a/pkgs/tools/networking/fping/default.nix b/pkgs/tools/networking/fping/default.nix
index df36d8092579..99c0bbe08e99 100644
--- a/pkgs/tools/networking/fping/default.nix
+++ b/pkgs/tools/networking/fping/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-HuUmjAY9dmRq8rRCYFLn2BpCtlfmp32OfT0uYP10Cf4=";
   };
 
+  outputs = [ "out" "man" ];
+
   configureFlags = [ "--enable-ipv6" "--enable-ipv4" ];
 
   meta = with lib; {
diff --git a/pkgs/tools/networking/inetutils/default.nix b/pkgs/tools/networking/inetutils/default.nix
index cbd327b07297..98c6d914d836 100644
--- a/pkgs/tools/networking/inetutils/default.nix
+++ b/pkgs/tools/networking/inetutils/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-h2l9YKMeELXLhqnwZR4ex77pgyDQSMBzlDGqw9V2T7Y=";
   };
 
-  outputs = ["out" "apparmor"];
+  outputs = [ "out" "apparmor" "man" ];
 
   patches = [
     # https://git.congatec.com/yocto/meta-openembedded/commit/3402bfac6b595c622e4590a8ff5eaaa854e2a2a3
diff --git a/pkgs/tools/networking/mtr/default.nix b/pkgs/tools/networking/mtr/default.nix
index c586d6a75ef1..a31fdea952c4 100644
--- a/pkgs/tools/networking/mtr/default.nix
+++ b/pkgs/tools/networking/mtr/default.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation rec {
 
   configureFlags = lib.optional (!withGtk) "--without-gtk";
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook pkg-config ];
 
   buildInputs = [ ncurses jansson ]
diff --git a/pkgs/tools/networking/ookla-speedtest/default.nix b/pkgs/tools/networking/ookla-speedtest/default.nix
index e36d5f7f1777..531f19430250 100644
--- a/pkgs/tools/networking/ookla-speedtest/default.nix
+++ b/pkgs/tools/networking/ookla-speedtest/default.nix
@@ -38,12 +38,14 @@ stdenv.mkDerivation rec {
 
   sourceRoot = ".";
 
+  outputs = [ "out" "man" ];
+
   dontBuild = true;
   dontConfigure = true;
 
   installPhase = ''
     install -D speedtest $out/bin/speedtest
-    install -D speedtest.5 $out/share/man/man5/speedtest.5
+    install -D speedtest.5 $man/share/man/man5/speedtest.5
   '';
 
   meta = with lib; {
diff --git a/pkgs/tools/networking/openresolv/default.nix b/pkgs/tools/networking/openresolv/default.nix
index e937c6bcdf60..c56ed8d8c717 100644
--- a/pkgs/tools/networking/openresolv/default.nix
+++ b/pkgs/tools/networking/openresolv/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-rpfzAIzuiO+QTFhN+tHND+OQOyX/GUPvLLX3CSSwqA4=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ makeWrapper ];
 
   configurePhase =
diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 5bae2050fbfc..fd15d74d00a6 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -55,6 +55,8 @@ stdenv.mkDerivation {
       substituteInPlace Makefile.in --replace '$(INSTALL) -m 4711' '$(INSTALL) -m 0711'
     '';
 
+  outputs = [ "out" "man" ];
+
   strictDeps = true;
   nativeBuildInputs = [ autoreconfHook pkg-config ]
     # This is not the same as the libkrb5 from the inputs! pkgs.libkrb5 is
@@ -158,7 +160,7 @@ stdenv.mkDerivation {
     # Install ssh-copy-id, it's very useful.
     cp contrib/ssh-copy-id $out/bin/
     chmod +x $out/bin/ssh-copy-id
-    cp contrib/ssh-copy-id.1 $out/share/man/man1/
+    cp contrib/ssh-copy-id.1 $man/share/man/man1/
   '';
 
   installTargets = [ "install-nokeys" ];
diff --git a/pkgs/tools/networking/openssh/copyid.nix b/pkgs/tools/networking/openssh/copyid.nix
index 40707c2a7346..d4ae70bcbe5b 100644
--- a/pkgs/tools/networking/openssh/copyid.nix
+++ b/pkgs/tools/networking/openssh/copyid.nix
@@ -1,11 +1,12 @@
 { runCommand, openssh }:
 
 runCommand "ssh-copy-id-${openssh.version}" {
+  outputs = [ "out" "man" ];
   meta = openssh.meta // {
     description = "A tool to copy SSH public keys to a remote machine";
     priority = (openssh.meta.priority or 0) - 1;
   };
 } ''
   install -Dm 755 {${openssh},$out}/bin/ssh-copy-id
-  install -Dm 644 {${openssh},$out}/share/man/man1/ssh-copy-id.1.gz
+  install -Dm 644 {${openssh.man},$man}/share/man/man1/ssh-copy-id.1.gz
 ''
diff --git a/pkgs/tools/networking/slirp4netns/default.nix b/pkgs/tools/networking/slirp4netns/default.nix
index 2b2091d85b27..197765ae269c 100644
--- a/pkgs/tools/networking/slirp4netns/default.nix
+++ b/pkgs/tools/networking/slirp4netns/default.nix
@@ -21,6 +21,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-6kfL0ZjXzcyZl3remLi25RMLWCpg+a8EHC1M5LJE4a4=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook pkg-config ];
 
   buildInputs = [ glib libcap libseccomp libslirp ];
diff --git a/pkgs/tools/networking/socat/default.nix b/pkgs/tools/networking/socat/default.nix
index 58d33bc886f5..8a705468cc58 100644
--- a/pkgs/tools/networking/socat/default.nix
+++ b/pkgs/tools/networking/socat/default.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation rec {
       --replace /sbin/ifconfig ifconfig
   '';
 
+  outputs = [ "out" "man" ];
+
   buildInputs = [ openssl readline ];
 
   hardeningEnable = [ "pie" ];
diff --git a/pkgs/tools/networking/tcpdump/default.nix b/pkgs/tools/networking/tcpdump/default.nix
index 996466901201..648993cf7b6a 100644
--- a/pkgs/tools/networking/tcpdump/default.nix
+++ b/pkgs/tools/networking/tcpdump/default.nix
@@ -13,6 +13,8 @@ stdenv.mkDerivation rec {
     patchShebangs tests
   '';
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = lib.optional (stdenv.hostPlatform.isStatic) [ pkg-config ];
 
   nativeCheckInputs = [ perl ];
diff --git a/pkgs/tools/networking/wget/default.nix b/pkgs/tools/networking/wget/default.nix
index d5cec9284550..48357c91ca72 100644
--- a/pkgs/tools/networking/wget/default.nix
+++ b/pkgs/tools/networking/wget/default.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
     ./remove-runtime-dep-on-openssl-headers.patch
   ];
 
+  outputs = [ "out" "man" ];
+
   preConfigure = ''
     patchShebangs doc
 
diff --git a/pkgs/tools/security/ccrypt/default.nix b/pkgs/tools/security/ccrypt/default.nix
index 9da5a6d42c55..ad173fecedd3 100644
--- a/pkgs/tools/security/ccrypt/default.nix
+++ b/pkgs/tools/security/ccrypt/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "0kx4a5mhmp73ljknl2lcccmw9z3f5y8lqw0ghaymzvln1984g75i";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ perl ];
 
   hardeningDisable = [ "format" ];
diff --git a/pkgs/tools/security/gnupg/1compat.nix b/pkgs/tools/security/gnupg/1compat.nix
index 6625a4567954..a3ddc04630e1 100644
--- a/pkgs/tools/security/gnupg/1compat.nix
+++ b/pkgs/tools/security/gnupg/1compat.nix
@@ -4,6 +4,8 @@ stdenv.mkDerivation {
   pname = "gnupg1compat";
   version = gnupg.version;
 
+  outputs = [ "out" "man" ];
+
   builder = writeScript "gnupg1compat-builder" ''
     PATH=${coreutils}/bin
     # First symlink all top-level dirs
diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
index 95a6d9c0fa5f..9d41d31d7ddf 100644
--- a/pkgs/tools/security/gnupg/24.nix
+++ b/pkgs/tools/security/gnupg/24.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-Z+vgFsqQ+naIzmejh+vYLGJh6ViX23sj3yT/M1voW8Y=";
   };
 
+  outputs = [ "out" "man" ];
+
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ pkg-config texinfo ];
   buildInputs = [
diff --git a/pkgs/tools/security/mkpasswd/default.nix b/pkgs/tools/security/mkpasswd/default.nix
index 2ee71b8227eb..4152c622a568 100644
--- a/pkgs/tools/security/mkpasswd/default.nix
+++ b/pkgs/tools/security/mkpasswd/default.nix
@@ -4,6 +4,8 @@ stdenv.mkDerivation {
   pname = "mkpasswd";
   inherit (whois) version src patches;
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ perl pkg-config ];
   buildInputs = [ libxcrypt ];
 
diff --git a/pkgs/tools/security/sudo/default.nix b/pkgs/tools/security/sudo/default.nix
index 996baca2567f..dc6e0db7fd65 100644
--- a/pkgs/tools/security/sudo/default.nix
+++ b/pkgs/tools/security/sudo/default.nix
@@ -57,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
       installFlags="sudoers_uid=$(id -u) sudoers_gid=$(id -g) sysconfdir=$out/etc rundir=$TMPDIR/dummy vardir=$TMPDIR/dummy DESTDIR=/"
     '';
 
+  outputs = [ "out" "man" ];
+
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ groff ];
   buildInputs = [ pam ];
diff --git a/pkgs/tools/system/ddrescue/default.nix b/pkgs/tools/system/ddrescue/default.nix
index 2b5e7e7bd33e..cd3857c3976a 100644
--- a/pkgs/tools/system/ddrescue/default.nix
+++ b/pkgs/tools/system/ddrescue/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-ZibAenyhzB0DytCVhSLFJ5sVYiLTLDQugRF8/vrrEME=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ lzip ];
 
   doCheck = true; # not cross;
diff --git a/pkgs/tools/system/efibootmgr/default.nix b/pkgs/tools/system/efibootmgr/default.nix
index 1eda5cbbce55..94227c00836b 100644
--- a/pkgs/tools/system/efibootmgr/default.nix
+++ b/pkgs/tools/system/efibootmgr/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-DYYQGALEn2+mRHgqCJsA7OQCF7xirIgQlWexZ9uoKcg=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ efivar popt ];
diff --git a/pkgs/tools/system/gptfdisk/default.nix b/pkgs/tools/system/gptfdisk/default.nix
index ea6b12ac5eb0..870d23b236e9 100644
--- a/pkgs/tools/system/gptfdisk/default.nix
+++ b/pkgs/tools/system/gptfdisk/default.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation rec {
       "/usr/local/Cellar/ncurses/6.2/lib/libncurses.dylib" "${ncurses.out}/lib/libncurses.dylib"
   '';
 
+  outputs = [ "out" "man" ];
+
   buildPhase = lib.optionalString stdenv.isDarwin "make -f Makefile.mac";
   buildInputs = [ libuuid popt icu ncurses ];
 
diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
index 20274695f8ac..6acf5475ce59 100644
--- a/pkgs/tools/system/htop/default.nix
+++ b/pkgs/tools/system/htop/default.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-qDhQkzY2zj2yxbgFUXwE0MGEgAFOsAhnapUuetO9WTw=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook ]
     ++ lib.optional stdenv.isLinux pkg-config
   ;
diff --git a/pkgs/tools/system/inxi/default.nix b/pkgs/tools/system/inxi/default.nix
index a376146032ac..23fd9656399a 100644
--- a/pkgs/tools/system/inxi/default.nix
+++ b/pkgs/tools/system/inxi/default.nix
@@ -31,6 +31,8 @@ in stdenv.mkDerivation rec {
     sha256 = "sha256-/EutIHQGLiRcRD/r8LJYG7oJBb7EAhR5cn6QiC7zMOc=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ perl ];
 
diff --git a/pkgs/tools/system/ioping/default.nix b/pkgs/tools/system/ioping/default.nix
index f610258cf503..289c52b71ad2 100644
--- a/pkgs/tools/system/ioping/default.nix
+++ b/pkgs/tools/system/ioping/default.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  outputs = [ "out" "man" ];
+
   makeFlags = [ "PREFIX=$(out)" ];
 
   meta = with lib; {
diff --git a/pkgs/tools/system/logrotate/default.nix b/pkgs/tools/system/logrotate/default.nix
index e92f34188f4f..83e7345dfb94 100644
--- a/pkgs/tools/system/logrotate/default.nix
+++ b/pkgs/tools/system/logrotate/default.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
     "--with-uncompress-command=${gzip}/bin/gunzip"
   ];
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ popt ] ++ lib.optionals aclSupport [ acl ];
 
diff --git a/pkgs/tools/system/pciutils/default.nix b/pkgs/tools/system/pciutils/default.nix
index 2dd628f99e94..321f7698ebb7 100644
--- a/pkgs/tools/system/pciutils/default.nix
+++ b/pkgs/tools/system/pciutils/default.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-I4ouJxZnMOU6F/4Hv60ingf6ObYYEX5ZRLbX7an7sOk=";
   };
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ which zlib ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ IOKit ]
diff --git a/pkgs/tools/system/sg3_utils/default.nix b/pkgs/tools/system/sg3_utils/default.nix
index 3975a5927f47..fa11fc3b4537 100644
--- a/pkgs/tools/system/sg3_utils/default.nix
+++ b/pkgs/tools/system/sg3_utils/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-1itsPPIDkPpzVwRDkAhBZtJfHZMqETXEULaf5cKD13M=";
   };
 
+  outputs = [ "out" "man" ];
+
   meta = with lib; {
     homepage = "https://sg.danny.cz/sg/";
     description = "Utilities that send SCSI commands to devices";
diff --git a/pkgs/tools/system/smartmontools/default.nix b/pkgs/tools/system/smartmontools/default.nix
index 55ec05d2a9a7..024437e40dc0 100644
--- a/pkgs/tools/system/smartmontools/default.nix
+++ b/pkgs/tools/system/smartmontools/default.nix
@@ -44,6 +44,8 @@ stdenv.mkDerivation rec {
     "--without-update-smart-drivedb"
   ];
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = lib.optionals stdenv.isDarwin [ IOKit ApplicationServices ];
   enableParallelBuilding = true;
diff --git a/pkgs/tools/system/testdisk/default.nix b/pkgs/tools/system/testdisk/default.nix
index 9fe76c59052f..667dd21bb62d 100644
--- a/pkgs/tools/system/testdisk/default.nix
+++ b/pkgs/tools/system/testdisk/default.nix
@@ -33,6 +33,8 @@ assert enableQt -> qwt != null;
 
   enableParallelBuilding = true;
 
+  outputs = [ "out" "man" ];
+
   buildInputs = [
     ncurses
     libuuid
diff --git a/pkgs/tools/system/tree/default.nix b/pkgs/tools/system/tree/default.nix
index 191f9466f339..23c80c54c144 100644
--- a/pkgs/tools/system/tree/default.nix
+++ b/pkgs/tools/system/tree/default.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-aPz1ROUeAKDmMjEtAaL2AguF54/CbIYWpL4Qovv2ftQ=";
   };
 
+  outputs = [ "out" "man" ];
+
   preConfigure = ''
     makeFlagsArray+=(${systemFlags})
   '';
diff --git a/pkgs/tools/system/which/default.nix b/pkgs/tools/system/which/default.nix
index 831791a2f8be..8a7b9a66fd4c 100644
--- a/pkgs/tools/system/which/default.nix
+++ b/pkgs/tools/system/which/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-9KJFuUEks3fYtJZGv0IfkVXTaqdhS26/g3BdP/x26q0=";
   };
 
+  outputs = [ "out" "man" ];
+
   strictDeps = true;
   enableParallelBuilding = true;
 
diff --git a/pkgs/tools/text/diffutils/default.nix b/pkgs/tools/text/diffutils/default.nix
index 040f363fa55d..64f17ee03b97 100644
--- a/pkgs/tools/text/diffutils/default.nix
+++ b/pkgs/tools/text/diffutils/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-kOXpPMck5OvhLt6A3xY0Bjx6hVaSaFkZv+YLVWyb0J4=";
   };
 
-  outputs = [ "out" "info" ];
+  outputs = [ "out" "info" "man" ];
 
   nativeBuildInputs = [ (lib.getBin xz) ];
   /* If no explicit coreutils is given, use the one from stdenv. */
diff --git a/pkgs/tools/text/gnugrep/default.nix b/pkgs/tools/text/gnugrep/default.nix
index 7559ef890ad2..815e9bc57771 100644
--- a/pkgs/tools/text/gnugrep/default.nix
+++ b/pkgs/tools/text/gnugrep/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
   '' else null;
 
   nativeCheckInputs = [ perl glibcLocales ];
-  outputs = [ "out" "info" ]; # the man pages are rather small
+  outputs = [ "out" "info" "man" ]; # the man pages are rather small
 
   buildInputs = [ pcre2 libiconv ];
 
diff --git a/pkgs/tools/text/gnupatch/default.nix b/pkgs/tools/text/gnupatch/default.nix
index f4cb20202f0b..ceabe5413772 100644
--- a/pkgs/tools/text/gnupatch/default.nix
+++ b/pkgs/tools/text/gnupatch/default.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation rec {
     ./CVE-2019-13638-and-CVE-2018-20969.patch
   ];
 
+  outputs = [ "out" "man" ];
+
   nativeBuildInputs = [ autoreconfHook ];
 
   configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
diff --git a/pkgs/tools/text/gnused/default.nix b/pkgs/tools/text/gnused/default.nix
index f493e4f358d6..be1a74ad898b 100644
--- a/pkgs/tools/text/gnused/default.nix
+++ b/pkgs/tools/text/gnused/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-biJrcy4c1zlGStaGK9Ghq6QteYKSLaelNRljHSSXUYE=";
   };
 
-  outputs = [ "out" "info" ];
+  outputs = [ "out" "info" "man" ];
 
   nativeBuildInputs = [ perl ];
   preConfigure = "patchShebangs ./build-aux/help2man";
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 0b4118717108..d8a7512dfefb 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -4763,6 +4763,7 @@ with self; {
       url = "mirror://cpan/authors/id/R/RU/RURBAN/Cpanel-JSON-XS-4.37.tar.gz";
       hash = "sha256-wkFhWg4X/3Raqoa79Gam4pzSQFFeZfBqegUBe2GebUs=";
     };
+    outputs = [ "out" "man" ];
     meta = {
       description = "CPanel fork of JSON::XS, fast and correct serializing";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
@@ -7272,6 +7273,7 @@ with self; {
       url = "mirror://cpan/authors/id/T/TI/TIMB/DBI-1.643.tar.gz";
       hash = "sha256-iiuZPbVgosNzwXTul2pRAn3XgOx2auF2IMIDk9LoNvo=";
     };
+    outputs = [ "out" "man" ];
     postInstall = lib.optionalString (perl ? crossVersion) ''
       mkdir -p $out/${perl.libPrefix}/cross_perl/${perl.version}/DBI
       cat > $out/${perl.libPrefix}/cross_perl/${perl.version}/DBI.pm <<EOF
@@ -13499,6 +13501,7 @@ with self; {
       url = "mirror://cpan/authors/id/M/ML/MLEHMANN/JSON-XS-4.03.tar.gz";
       hash = "sha256-UVU29F8voafojIgkUzdY0BIdJnq5y0U6G1iHyKVrkGg=";
     };
+    outputs = [ "out" "man" ];
     propagatedBuildInputs = [ TypesSerialiser ];
     buildInputs = [ CanaryStability ];
     meta = {
@@ -14699,6 +14702,8 @@ with self; {
       substituteInPlace Makefile.PL --replace 'if has_module' 'if 0; #'
     '';
     doCheck = !stdenv.isDarwin;
+    outputs = [ "out" "man" ];
+
     nativeCheckInputs = [ HTTPDaemon TestFatal TestNeeds TestRequiresInternet ];
     meta = {
       description = "The World-Wide Web library for Perl";
@@ -23321,6 +23326,7 @@ with self; {
       url = "mirror://cpan/authors/id/R/RO/ROSCH/String-ShellQuote-1.04.tar.gz";
       hash = "sha256-5gY2UDjOINZG0lXIBe/90y+GR18Y1DynVFWwDk2G3TU=";
     };
+    outputs = [ "out" "man" ];
     doCheck = !stdenv.isDarwin;
     meta = {
       description = "Quote strings for passing through the shell";
