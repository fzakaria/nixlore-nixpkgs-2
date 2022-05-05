From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] treewide: split info output
Date: Thu, 05 May 2022 14:39:47 +0000
Message-ID: <171666.patch.0bb3d7b27697@nixpkgs.nixlore.dev>
In-Reply-To: <171666@nixpkgs.nixlore.dev>
References: <171666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171666/commits/0bb3d7b276976d168aea339ffa94842045c8fc37
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/ed/generic.nix    | 2 +-
 pkgs/development/libraries/gdbm/default.nix | 2 +-
 pkgs/servers/gpm/default.nix                | 2 +-
 pkgs/tools/archivers/cpio/default.nix       | 2 +-
 pkgs/tools/filesystems/mtools/default.nix   | 2 +-
 pkgs/tools/misc/bc/default.nix              | 2 +-
 pkgs/tools/misc/screen/default.nix          | 2 +-
 pkgs/tools/misc/time/default.nix            | 2 ++
 pkgs/tools/networking/inetutils/default.nix | 2 +-
 pkgs/tools/networking/wget/default.nix      | 2 +-
 pkgs/tools/security/gnupg/1compat.nix       | 2 +-
 pkgs/tools/security/gnupg/24.nix            | 2 +-
 pkgs/tools/system/ddrescue/default.nix      | 2 +-
 pkgs/tools/system/which/default.nix         | 2 +-
 14 files changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/editors/ed/generic.nix b/pkgs/applications/editors/ed/generic.nix
index 6ab5b8b65a61..42dd390c2a1f 100644
--- a/pkgs/applications/editors/ed/generic.nix
+++ b/pkgs/applications/editors/ed/generic.nix
@@ -18,7 +18,7 @@
 stdenv.mkDerivation {
   inherit pname version src patches;
 
-  outputs = [ "out" "man" ];
+  outputs = [ "out" "info" "man" ];
 
   nativeBuildInputs = [ lzip ];
 
diff --git a/pkgs/development/libraries/gdbm/default.nix b/pkgs/development/libraries/gdbm/default.nix
index 2ec83666d2e5..0171d34642b3 100644
--- a/pkgs/development/libraries/gdbm/default.nix
+++ b/pkgs/development/libraries/gdbm/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-dLEIHSH/8TrkvXwW5dblBKTCb3zeHcoNljpIQXS7ys0=";
   };
 
-  outputs = [ "out" "man" ];
+  outputs = [ "out" "info" "man" ];
 
   doCheck = true; # not cross;
 
diff --git a/pkgs/servers/gpm/default.nix b/pkgs/servers/gpm/default.nix
index 44978dbacd7e..00c8442fa353 100644
--- a/pkgs/servers/gpm/default.nix
+++ b/pkgs/servers/gpm/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     substituteInPlace src/prog/gpm-root.y --replace __sigemptyset sigemptyset
   '';
 
-  outputs = [ "out" "man" ];
+  outputs = [ "out" "info" "man" ];
 
   nativeBuildInputs = [ automake autoconf libtool flex bison texinfo ];
   buildInputs = [ ncurses ];
diff --git a/pkgs/tools/archivers/cpio/default.nix b/pkgs/tools/archivers/cpio/default.nix
index 8b2a88af1ac5..e95e7248a22e 100644
--- a/pkgs/tools/archivers/cpio/default.nix
+++ b/pkgs/tools/archivers/cpio/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-k3YQuXwymh7JJoVT+3gAN7z/8Nz/6XJevE/ZwaqQdds=";
   };
 
-  outputs = [ "out" "man" ];
+  outputs = [ "out" "info" "man" ];
 
   nativeBuildInputs = [ autoreconfHook ];
 
diff --git a/pkgs/tools/filesystems/mtools/default.nix b/pkgs/tools/filesystems/mtools/default.nix
index 0cd3b9ef1f1d..d367bdcb0883 100644
--- a/pkgs/tools/filesystems/mtools/default.nix
+++ b/pkgs/tools/filesystems/mtools/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   patches = lib.optional stdenv.isDarwin ./UNUSED-darwin.patch;
 
-  outputs = [ "out" "man" ];
+  outputs = [ "out" "info" "man" ];
 
   # fails to find X on darwin
   configureFlags = lib.optional stdenv.isDarwin "--without-x";
diff --git a/pkgs/tools/misc/bc/default.nix b/pkgs/tools/misc/bc/default.nix
index 6d503c175f3d..b523478e733a 100644
--- a/pkgs/tools/misc/bc/default.nix
+++ b/pkgs/tools/misc/bc/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     sha256 = "62adfca89b0a1c0164c2cdca59ca210c1d44c3ffc46daf9931cf4942664cb02a";
   };
 
-  outputs = [ "out" "man" ];
+  outputs = [ "out" "info" "man" ];
 
   configureFlags = [ "--with-readline" ];
 
diff --git a/pkgs/tools/misc/screen/default.nix b/pkgs/tools/misc/screen/default.nix
index aa6a28538169..567f56397e98 100644
--- a/pkgs/tools/misc/screen/default.nix
+++ b/pkgs/tools/misc/screen/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     "--enable-rxvt_osc"
   ];
 
-  outputs = [ "out" "man" ];
+  outputs = [ "out" "info" "man" ];
 
   nativeBuildInputs = [
     autoreconfHook
diff --git a/pkgs/tools/misc/time/default.nix b/pkgs/tools/misc/time/default.nix
index 1df89b323838..9e498ca53ffb 100644
--- a/pkgs/tools/misc/time/default.nix
+++ b/pkgs/tools/misc/time/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-+6zwyB5iQp3z4zvaTO44dWYE8Y4B2XczjiMwaj47Uh4=";
   };
 
+  outputs = [ "out" "info" ];
+
   meta = {
     description = "Tool that runs programs and summarizes the system resources they use";
     longDescription = ''
diff --git a/pkgs/tools/networking/inetutils/default.nix b/pkgs/tools/networking/inetutils/default.nix
index 98c6d914d836..bdd47b8d4f3f 100644
--- a/pkgs/tools/networking/inetutils/default.nix
+++ b/pkgs/tools/networking/inetutils/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-h2l9YKMeELXLhqnwZR4ex77pgyDQSMBzlDGqw9V2T7Y=";
   };
 
-  outputs = [ "out" "apparmor" "man" ];
+  outputs = [ "out" "apparmor" "info" "man" ];
 
   patches = [
     # https://git.congatec.com/yocto/meta-openembedded/commit/3402bfac6b595c622e4590a8ff5eaaa854e2a2a3
diff --git a/pkgs/tools/networking/wget/default.nix b/pkgs/tools/networking/wget/default.nix
index 48357c91ca72..517b731fbd8a 100644
--- a/pkgs/tools/networking/wget/default.nix
+++ b/pkgs/tools/networking/wget/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     ./remove-runtime-dep-on-openssl-headers.patch
   ];
 
-  outputs = [ "out" "man" ];
+  outputs = [ "out" "info" "man" ];
 
   preConfigure = ''
     patchShebangs doc
diff --git a/pkgs/tools/security/gnupg/1compat.nix b/pkgs/tools/security/gnupg/1compat.nix
index a3ddc04630e1..e40622051307 100644
--- a/pkgs/tools/security/gnupg/1compat.nix
+++ b/pkgs/tools/security/gnupg/1compat.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation {
   pname = "gnupg1compat";
   version = gnupg.version;
 
-  outputs = [ "out" "man" ];
+  outputs = [ "out" "info" "man" ];
 
   builder = writeScript "gnupg1compat-builder" ''
     PATH=${coreutils}/bin
diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
index 9d41d31d7ddf..7fd739a6f050 100644
--- a/pkgs/tools/security/gnupg/24.nix
+++ b/pkgs/tools/security/gnupg/24.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-Z+vgFsqQ+naIzmejh+vYLGJh6ViX23sj3yT/M1voW8Y=";
   };
 
-  outputs = [ "out" "man" ];
+  outputs = [ "out" "info" "man" ];
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ pkg-config texinfo ];
diff --git a/pkgs/tools/system/ddrescue/default.nix b/pkgs/tools/system/ddrescue/default.nix
index cd3857c3976a..f693b8e4e8c5 100644
--- a/pkgs/tools/system/ddrescue/default.nix
+++ b/pkgs/tools/system/ddrescue/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-ZibAenyhzB0DytCVhSLFJ5sVYiLTLDQugRF8/vrrEME=";
   };
 
-  outputs = [ "out" "man" ];
+  outputs = [ "out" "info" "man" ];
 
   nativeBuildInputs = [ lzip ];
 
diff --git a/pkgs/tools/system/which/default.nix b/pkgs/tools/system/which/default.nix
index 8a7b9a66fd4c..5bd00bd3d3f8 100644
--- a/pkgs/tools/system/which/default.nix
+++ b/pkgs/tools/system/which/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-9KJFuUEks3fYtJZGv0IfkVXTaqdhS26/g3BdP/x26q0=";
   };
 
-  outputs = [ "out" "man" ];
+  outputs = [ "out" "info" "man" ];
 
   strictDeps = true;
   enableParallelBuilding = true;
