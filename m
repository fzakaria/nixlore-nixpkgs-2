From: "Armeen Mahdian" <mahdianarmeen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lvtk: 1.2.0 -> unstable-2022-01-19
Date: Mon, 25 Apr 2022 15:22:53 +0000
Message-ID: <170277.patch.0e4e53559c90@nixpkgs.nixlore.dev>
In-Reply-To: <170277@nixpkgs.nixlore.dev>
References: <170277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170277/commits/0e4e53559c9099e28607e807b7e0611ec9c30b5f
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/audio/lvtk/default.nix          | 22 +++++--------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/libraries/audio/lvtk/default.nix b/pkgs/development/libraries/audio/lvtk/default.nix
index 414634f07070..73ae7c789d8b 100644
--- a/pkgs/development/libraries/audio/lvtk/default.nix
+++ b/pkgs/development/libraries/audio/lvtk/default.nix
@@ -1,31 +1,21 @@
-{ lib, stdenv, fetchFromGitHub, boost, gtkmm2, lv2, pkg-config, python2, wafHook }:
+{ lib, stdenv, fetchFromGitHub, boost, gtkmm2, lv2, pkg-config, python3, wafHook }:
 
 stdenv.mkDerivation rec {
   pname = "lvtk";
-  version = "1.2.0";
+  version = "unstable-2022-01-19";
 
   src = fetchFromGitHub {
     owner = "lvtk";
     repo = "lvtk";
-    rev = version;
-    sha256 = "sha256-6IoyhBig3Nvc4Y8F0w8b1up6sn8O2RmoUVaBQ//+Aaw=";
+    rev = "a73feabe772f9650aa071e6a4df660e549ab7c48";
+    hash = "sha256-UukdDortjSAgMKknRtkfaXGUvIQM4xZEQ6hSSRbalWk=";
   };
 
-  nativeBuildInputs = [ pkg-config python2 wafHook ];
-  buildInputs = [ boost gtkmm2 lv2 ];
+  nativeBuildInputs = [ pkg-config python3 wafHook ];
+  buildInputs = [ lv2 ];
 
   enableParallelBuilding = true;
 
-  # Fix including the boost libraries during linking
-  postPatch = ''
-    sed -i '/target[ ]*= "ttl2c"/ ilib=["boost_system"],' tools/wscript_build
-  '';
-
-  wafConfigureFlags = [
-    "--boost-includes=${boost.dev}/include"
-    "--boost-libs=${boost.out}/lib"
-  ];
-
   meta = with lib; {
     description = "A set C++ wrappers around the LV2 C API";
     homepage = "https://lvtk.org/";
