From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mlterm: clean up libssh support
Date: Mon, 10 Apr 2023 07:43:14 +0000
Message-ID: <225548.patch.45393fdf99b2@nixpkgs.nixlore.dev>
In-Reply-To: <225548@nixpkgs.nixlore.dev>
References: <225548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225548/commits/45393fdf99b2f999720e5d043b77634b2f846871
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openssl is not necessary as a direct dep and we no longer need the linker magic.
---
 .../terminal-emulators/mlterm/default.nix     | 19 ++++---------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 4 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
index af2d9d8fd9d7..c3ee29545535 100644
--- a/pkgs/applications/terminal-emulators/mlterm/default.nix
+++ b/pkgs/applications/terminal-emulators/mlterm/default.nix
@@ -2,7 +2,7 @@
 , libX11, gdk-pixbuf, cairo, libXft, gtk3, vte
 , harfbuzz #substituting glyphs with opentype fonts
 , fribidi, m17n_lib #bidi and encoding
-, openssl, libssh2 #build-in ssh
+, libssh2 #build-in ssh
 , fcitx5, fcitx5-gtk, ibus, uim #IME
 , wrapGAppsHook #color picker in mlconfig
 , Cocoa #Darwin
@@ -29,11 +29,9 @@ stdenv.mkDerivation rec {
     harfbuzz
     fribidi
     vte
-  ] ++ lib.optionals (!stdenv.isDarwin) [
-    # need linker magic, not adapted for Darwin yet
-    openssl
-    libssh2
 
+    libssh2
+  ] ++ lib.optionals (!stdenv.isDarwin) [
     # Not supported on Darwin
     m17n_lib
 
@@ -62,15 +60,6 @@ stdenv.mkDerivation rec {
       --replace "-m 2755 -g utmp" " " \
       --replace "-m 4755 -o root" " "
   '';
-  NIX_LDFLAGS = lib.optionalString (!stdenv.isDarwin) "
-    -L${stdenv.cc.cc.lib}/lib
-    -lX11 -lgdk_pixbuf-2.0 -lcairo -lfontconfig -lfreetype -lXft
-    -lvte-2.91 -lgtk-3 -lharfbuzz -lfribidi -lm17n
-  " + lib.optionalString (openssl != null) "
-    -lcrypto
-  " + lib.optionalString (libssh2 != null) "
-    -lssh2
-  ";
 
   configureFlags = [
     "--with-imagelib=gdk-pixbuf" #or mlimgloader depending on your bugs of choice
@@ -87,7 +76,7 @@ stdenv.mkDerivation rec {
     "--enable-m17nlib" #character encodings
   ] ++ lib.optionals stdenv.isDarwin [
     "--with-gui=quartz"
-  ] ++ lib.optionals (libssh2 == null) [ " --disable-ssh2" ];
+  ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 806f0e9b71c5..d02d74070667 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2563,8 +2563,6 @@ with pkgs;
   microcom = callPackage ../applications/terminal-emulators/microcom { };
 
   mlterm = darwin.apple_sdk_11_0.callPackage ../applications/terminal-emulators/mlterm {
-    libssh2 = null;
-    openssl = null;
     inherit (darwin.apple_sdk_11_0.frameworks) Cocoa;
   };
 
