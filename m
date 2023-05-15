From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_tartan:_unstable-2021-12-23_=E2=86=92_unstable-2023?= =?utf-8?q?-05-15?=
Date: Mon, 15 May 2023 21:24:03 +0000
Message-ID: <232096.patch.b3b5c68c5526@nixpkgs.nixlore.dev>
In-Reply-To: <232096@nixpkgs.nixlore.dev>
References: <232096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232096/commits/b3b5c68c5526d131763ac6c7ed03431db32440d9
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix build.

https://gitlab.freedesktop.org/tartan/tartan/-/compare/bd4ea95d8b3ce1258491e9fac7fcc37d2b241a16...6757cd29b5a33cf9496664cb03c6f4e61f150f19
---
 pkgs/development/tools/analysis/tartan/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/analysis/tartan/default.nix b/pkgs/development/tools/analysis/tartan/default.nix
index 1106d017cba1..3abd26925fb6 100644
--- a/pkgs/development/tools/analysis/tartan/default.nix
+++ b/pkgs/development/tools/analysis/tartan/default.nix
@@ -4,7 +4,7 @@
 , meson
 , ninja
 , pkg-config
-, llvmPackages
+, llvmPackages_16
 , gobject-introspection
 , glib
 , unstableGitUpdater
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation rec {
   pname = "tartan";
-  version = "unstable-2021-12-23";
+  version = "unstable-2023-05-15";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "tartan";
     repo = "tartan";
-    rev = "bd4ea95d8b3ce1258491e9fac7fcc37d2b241a16";
-    sha256 = "l3duPt8Kh/JljzOV+Dm26XbS7gZ+mmFfYUYofWSJRyo=";
+    rev = "6757cd29b5a33cf9496664cb03c6f4e61f150f19";
+    sha256 = "f3I12zjkF7pfVCE+TTJMWh3Jg6fHFwjDcp2AWtmTpao=";
   };
 
   nativeBuildInputs = [
@@ -31,8 +31,8 @@ stdenv.mkDerivation rec {
   buildInputs = [
     gobject-introspection
     glib
-    llvmPackages.libclang
-    llvmPackages.libllvm
+    llvmPackages_16.libclang
+    llvmPackages_16.libllvm
   ];
 
   passthru = {
@@ -40,6 +40,8 @@ stdenv.mkDerivation rec {
       # The updater tries src.url by default, which does not exist for fetchFromGitLab (fetchurl).
       url = "https://gitlab.freedesktop.org/tartan/tartan.git";
     };
+
+    llvmPackages = llvmPackages_16;
   };
 
   meta = with lib; {
