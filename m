From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cmake: switch to pname+version, cleanup, formatting
Date: Wed, 10 Nov 2021 19:28:19 +0000
Message-ID: <145405.patch.30b0eef08f87@nixpkgs.nixlore.dev>
In-Reply-To: <145405@nixpkgs.nixlore.dev>
References: <145405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145405/commits/30b0eef08f8746de1094f9048fb8f5bb09947611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

similar changes where already done in the current cmake version
---
 .../tools/build-managers/cmake/2.8.nix         | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/tools/build-managers/cmake/2.8.nix b/pkgs/development/tools/build-managers/cmake/2.8.nix
index 9dabd7b35560..948435460dcc 100644
--- a/pkgs/development/tools/build-managers/cmake/2.8.nix
+++ b/pkgs/development/tools/build-managers/cmake/2.8.nix
@@ -7,20 +7,12 @@ with lib;
 assert stdenv ? cc;
 assert stdenv.cc ? libc;
 
-let
-  os = lib.optionalString;
-  majorVersion = "2.8";
-  minorVersion = "12.2";
-  version = "${majorVersion}.${minorVersion}";
-in
-
 stdenv.mkDerivation rec {
-  name = "cmake-${os useNcurses "cursesUI-"}${os useQt4 "qt4UI-"}${version}";
-
-  inherit majorVersion;
+  pname = "cmake${lib.optionalString useNcurses "-cursesUI"}${lib.optionalString useQt4 "-qt4UI"}";
+  version = "2.8.12.2";
 
   src = fetchurl {
-    url = "${meta.homepage}files/v${majorVersion}/cmake-${version}.tar.gz";
+    url = "https://cmake.org/files/v${lib.versions.majorMinor version}/cmake-${version}.tar.gz";
     sha256 = "0phf295a9cby0v7zqdswr238v5aiy3rb2fs6dz39zjxbmzlp8rcc";
   };
 
@@ -56,11 +48,11 @@ stdenv.mkDerivation rec {
     (concatMap (p: [ (p.dev or p) (p.out or p) ]) buildInputs);
 
   configureFlags = [
-    "--docdir=/share/doc/${name}"
+    "--docdir=/share/doc/cmake-${version}"
     "--mandir=/share/man"
     "--system-libs"
     "--no-system-libarchive"
-   ] ++ lib.optional useQt4 "--qt-gui";
+  ] ++ lib.optional useQt4 "--qt-gui";
 
   setupHook = ./setup-hook.sh;
 
