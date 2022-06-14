From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qremotecontrol-server: 2.4.1 -> 2.4.2
Date: Tue, 14 Jun 2022 16:21:39 +0000
Message-ID: <177662.patch.969f5256830f@nixpkgs.nixlore.dev>
In-Reply-To: <177662@nixpkgs.nixlore.dev>
References: <177662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177662/commits/969f5256830f1397a7894e36add77681240306c5
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/qremotecontrol-server/default.nix        | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/misc/qremotecontrol-server/default.nix b/pkgs/servers/misc/qremotecontrol-server/default.nix
index 4e752a0e2841..301b217c5fca 100644
--- a/pkgs/servers/misc/qremotecontrol-server/default.nix
+++ b/pkgs/servers/misc/qremotecontrol-server/default.nix
@@ -1,5 +1,6 @@
-{ lib, stdenv
-, fetchurl
+{ lib
+, stdenv
+, fetchgit
 , qmake4Hook
 , qt4
 , xorg
@@ -7,11 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "qremotecontrol-server";
-  version = "2.4.1";
+  version = "2.4.2";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/project/qrc/${version}/qremotecontrol-${version}.tar.bz2";
-    sha256 = "07hzc9959a56b49jgmcv8ry8b9sppklvqs9kns3qjj3v9d22nbrp";
+  # There is no 2.4.2 release tarball, but there is a git tag
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/qrc/gitcode";
+    rev = version;
+    sha256 = "sha256-i3X575SbrWV8kWWHAhXvKl5aSKFZm0VyrJOiL7eYrCo=";
   };
 
   nativeBuildInputs = [ qmake4Hook ];
