From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_036/100]_libdex:_0.1.0_=E2=86=92_0.1.1?=
Date: Wed, 05 Apr 2023 11:13:20 +0000
Message-ID: <224806.patch.bf1fbb402662@nixpkgs.nixlore.dev>
In-Reply-To: <224806@nixpkgs.nixlore.dev>
References: <224806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224806/commits/bf1fbb4026627aa00f2c1c40b5b0b64e9db94417
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libdex/-/compare/0.1.0...0.1.1

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/development/libraries/libdex/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libdex/default.nix b/pkgs/development/libraries/libdex/default.nix
index 90597f4076c6..5a27c2b0e217 100644
--- a/pkgs/development/libraries/libdex/default.nix
+++ b/pkgs/development/libraries/libdex/default.nix
@@ -9,12 +9,12 @@
 , vala
 , glib
 , liburing
-, gitUpdater
+, gnome
 }:
 
 stdenv.mkDerivation rec {
   pname = "libdex";
-  version = "0.1.0";
+  version = "0.1.1";
 
   outputs = [ "out" "dev" "devdoc" ];
 
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     owner = "GNOME";
     repo = "libdex";
     rev = version;
-    sha256 = "1SluktcmEf1CirYronhan8xmgY227hfnKE4VTPa9ICw=";
+    sha256 = "wOGHbios95s2LSCN517/cF5MS9YQ+kNliMU4iHFYges=";
   };
 
   nativeBuildInputs = [
@@ -51,7 +51,9 @@ stdenv.mkDerivation rec {
     moveToOutput "share/doc" "$devdoc"
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = gnome.updateScript {
+    packageName = pname;
+  };
 
   meta = with lib; {
     description = "Library supporting deferred execution for GNOME and GTK";
