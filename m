From: =?utf-8?q?Milan_P=C3=A4ssler?= <milan@petabyte.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] thunderbird: build with latest Rust
Date: Sat, 01 May 2021 11:53:03 +0000
Message-ID: <121390.patch.880e2de2f9ec@nixpkgs.nixlore.dev>
In-Reply-To: <121390@nixpkgs.nixlore.dev>
References: <121390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121390/commits/880e2de2f9ec6d56c9a52a0d6732fe56aeb5c419
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/thunderbird/default.nix       | 9 ++++-----
 pkgs/top-level/all-packages.nix                          | 3 ---
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
index 8e176638da60..24dcf1b3d2e8 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/default.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
@@ -29,7 +29,7 @@
 , libstartup_notification
 , libvpx
 , libwebp
-, llvmPackages
+, llvmPackages_11
 , m4
 , makeDesktopItem
 , nasm
@@ -87,7 +87,7 @@ stdenv.mkDerivation rec {
     cargo
     copyDesktopItems
     gnused
-    llvmPackages.llvm
+    llvmPackages_11.llvm
     m4
     nasm
     nodejs
@@ -220,7 +220,6 @@ stdenv.mkDerivation rec {
     "--with-system-webp"
     "--with-system-libvpx"
 
-    "--enable-rust-simd"
     "--enable-crashreporter"
     "--enable-default-toolkit=${toolkitValue}"
     "--enable-js-shell"
@@ -242,8 +241,8 @@ stdenv.mkDerivation rec {
     "--enable-strip"
   ]) ++ lib.optionals (!stdenv.hostPlatform.isi686) [
     # on i686-linux: --with-libclang-path is not available in this configuration
-    "--with-libclang-path=${llvmPackages.libclang}/lib"
-    "--with-clang-path=${llvmPackages.clang}/bin/clang"
+    "--with-libclang-path=${llvmPackages_11.libclang}/lib"
+    "--with-clang-path=${llvmPackages_11.clang}/bin/clang"
   ] ++ lib.optional alsaSupport "--enable-alsa"
   ++ lib.optional calendarSupport "--enable-calendar"
   ++ lib.optional enableOfficialBranding "--enable-official-branding"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80373d50963e..3563e240ce1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26307,9 +26307,6 @@ in
   thunderbird = thunderbird-78;
 
   thunderbird-78 = callPackage ../applications/networking/mailreaders/thunderbird {
-    # Using older Rust for workaround:
-    # https://bugzilla.mozilla.org/show_bug.cgi?id=1663715
-    inherit (rustPackages_1_45) cargo rustc;
     libpng = libpng_apng;
     icu = icu67;
     libvpx = libvpx_1_8;
