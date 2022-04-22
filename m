From: "Armeen Mahdian" <mahdianarmeen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qcachegrind: drop python profiling support
Date: Fri, 22 Apr 2022 22:02:02 +0000
Message-ID: <169858.patch.187c58e74de2@nixpkgs.nixlore.dev>
In-Reply-To: <169858@nixpkgs.nixlore.dev>
References: <169858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169858/commits/187c58e74de2407c7d65462923b9e4a9513dbcb0
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qcachegrind's hotshot2calltree script requires python2
---
 pkgs/development/tools/analysis/qcachegrind/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/analysis/qcachegrind/default.nix b/pkgs/development/tools/analysis/qcachegrind/default.nix
index 5ce79a092488..ff27c68bee3c 100644
--- a/pkgs/development/tools/analysis/qcachegrind/default.nix
+++ b/pkgs/development/tools/analysis/qcachegrind/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, qmake, qtbase, perl, python2, php, kcachegrind, wrapQtAppsHook }:
+{ lib, stdenv, qmake, qtbase, perl, php, kcachegrind, wrapQtAppsHook }:
 
 stdenv.mkDerivation {
   pname = "qcachegrind";
@@ -6,7 +6,7 @@ stdenv.mkDerivation {
 
   src = kcachegrind.src;
 
-  buildInputs = [ qtbase perl python2 php ];
+  buildInputs = [ qtbase perl php ];
 
   nativeBuildInputs = [ qmake wrapQtAppsHook ];
 
@@ -15,7 +15,6 @@ stdenv.mkDerivation {
   postInstall = ''
      mkdir -p $out/bin
      cp -p converters/dprof2calltree $out/bin/dprof2calltree
-     cp -p converters/hotshot2calltree.in $out/bin/hotshot2calltree
      cp -p converters/memprof2calltree $out/bin/memprof2calltree
      cp -p converters/op2calltree $out/bin/op2calltree
      cp -p converters/pprof2calltree $out/bin/pprof2calltree
