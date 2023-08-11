From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ledit:_2.04_=E2=86=92_2.06?=
Date: Fri, 11 Aug 2023 19:33:37 +0000
Message-ID: <248576.patch.c86c966b0e1a@nixpkgs.nixlore.dev>
In-Reply-To: <248576@nixpkgs.nixlore.dev>
References: <248576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248576/commits/c86c966b0e1a78e268bca9277ae42583c96f177c
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ledit/default.nix | 25 ++++++++++++++++---------
 pkgs/top-level/all-packages.nix   |  4 +---
 2 files changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/misc/ledit/default.nix b/pkgs/tools/misc/ledit/default.nix
index 6070bfb2fafb..01810ceaf2f4 100644
--- a/pkgs/tools/misc/ledit/default.nix
+++ b/pkgs/tools/misc/ledit/default.nix
@@ -1,31 +1,38 @@
-{ lib, stdenv, fetchzip, ocaml, camlp5}:
+{ lib, stdenv, fetchFromGitHub, ocamlPackages }:
 
 stdenv.mkDerivation {
   pname = "ledit";
-  version = "2.04";
+  version = "2.06";
 
-  src = fetchzip {
-    url = "http://pauillac.inria.fr/~ddr/ledit/distrib/src/ledit-2.04.tgz";
-    sha512 = "16vlv6rcsddwrvsqqiwxdfv5rxvblhrx0k84g7pjibi0an241yx8aqf8cj4f4sgl5xfs3frqrdf12zqwjf2h4jvk8jyhyar8n0nj3g0";
+  src = fetchFromGitHub {
+    owner = "chetmurthy";
+    repo = "ledit";
+    rev = "3dbd668d9c69aab5ccd61f6b906c14122ae3271d";
+    hash = "sha256-9+isvwOw5Iw5OToztqZ5PiQPj6Pxl2ZqAC7UMF+tCM4=";
   };
 
   preBuild = ''
-    mkdir -p $out/bin
-    substituteInPlace Makefile --replace /bin/rm rm --replace BINDIR=/usr/local/bin BINDIR=$out/bin
+    substituteInPlace Makefile --replace /bin/rm rm --replace /usr/local/ $out/
   '';
 
   strictDeps = true;
 
-  nativeBuildInputs = [
+  nativeBuildInputs = with ocamlPackages; [
     ocaml
+    findlib
     camlp5
   ];
 
+  buildInputs = with ocamlPackages; [
+    camlp5
+    camlp-streams
+  ];
+
+
   meta = with lib; {
     homepage = "http://pauillac.inria.fr/~ddr/ledit/";
     description = "A line editor, allowing to use shell commands with control characters like in emacs";
     license = licenses.bsd3;
     maintainers = [ maintainers.delta ];
-    broken = lib.versionOlder ocaml.version "4.03";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06f83b7f6ade..05aef1dbaa56 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10147,9 +10147,7 @@ with pkgs;
 
   lact = callPackage ../tools/system/lact { };
 
-  ledit = callPackage ../tools/misc/ledit {
-    inherit (ocaml-ng.ocamlPackages_4_11) ocaml camlp5;
-  };
+  ledit = callPackage ../tools/misc/ledit { };
 
   ledmon = callPackage ../tools/system/ledmon { };
 
