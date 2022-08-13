From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pyatspi: fix cross
Date: Sat, 13 Aug 2022 17:35:57 +0000
Message-ID: <186471.patch.c1896ff0654d@nixpkgs.nixlore.dev>
In-Reply-To: <186471@nixpkgs.nixlore.dev>
References: <186471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186471/commits/c1896ff0654d819901433dff9572175c773d958b
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3.10-pyatspi> checking for a Python interpreter with version >= 2.6... none
python3.10-pyatspi> configure: error: no suitable Python interpreter found

then after PYTHON=

python3.10-pyatspi> ./configure: line 3939: which: command not found
---
 pkgs/development/python-modules/pyatspi/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyatspi/default.nix b/pkgs/development/python-modules/pyatspi/default.nix
index f839dc4df312..d32a4a1ca3a1 100644
--- a/pkgs/development/python-modules/pyatspi/default.nix
+++ b/pkgs/development/python-modules/pyatspi/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, pkg-config, buildPythonPackage, isPy3k, at-spi2-core, pygobject3, gnome }:
+{ lib, fetchurl, pkg-config, buildPythonPackage, isPy3k, at-spi2-core, pygobject3, gnome, python }:
 
 buildPythonPackage rec {
   pname = "pyatspi";
@@ -17,6 +17,16 @@ buildPythonPackage rec {
     pygobject3
   ];
 
+  configureFlags = [
+    "PYTHON=${python.pythonForBuild.interpreter}"
+  ];
+
+  postPatch = ''
+    # useless python existence check for us
+    substituteInPlace configure \
+      --replace '&& ! which' '&& false'
+  '';
+
   disabled = !isPy3k;
 
   passthru = {
