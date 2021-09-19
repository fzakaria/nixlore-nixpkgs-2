From: "horhik" <horhik@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] Fabla: refactor
Date: Sun, 19 Sep 2021 08:30:06 +0000
Message-ID: <138505.patch.5a903fc78b96@nixpkgs.nixlore.dev>
In-Reply-To: <138505@nixpkgs.nixlore.dev>
References: <138505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138505/commits/5a903fc78b9601913521621c05f7dbead5876512
X-GitHub-Login: Horhik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/fabla/default.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/applications/audio/fabla/default.nix b/pkgs/applications/audio/fabla/default.nix
index 735d9bac7c9d..295ea8e4ad83 100644
--- a/pkgs/applications/audio/fabla/default.nix
+++ b/pkgs/applications/audio/fabla/default.nix
@@ -21,24 +21,10 @@ stdenv.mkDerivation rec {
   version = "1.3.2";
 
   src = fetchTarball {
-#    owner = "openAVproductions";
-#    repo = "openAV-Luppp";
-#    rev = "release-${version}";
     url = "https://github.com/openAVproductions/openAV-Fabla/tarball/master";
     sha256 = "1f6sh7y855xvhcnc9r73pdxnldwcs6f9ssvbypkwi5alkfa9zf14";
   };
 
-#  configurePhase = ''
-#
-#   mkdir build
-#   cd build
-#   cmake ..
-#  '';
-# buildPhase = ''
-#   make -j4
-#   make install
-#   '';
-#
   nativeBuildInputs = [
     cmake
     gnumake
@@ -46,7 +32,6 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-#    openav_ctlra
     lv2
     jack2
     cairo
