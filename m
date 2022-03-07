From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] txt2tags: 2.6 -> 3.7
Date: Mon, 07 Mar 2022 17:54:49 +0000
Message-ID: <163189.patch.b4d23589d9fc@nixpkgs.nixlore.dev>
In-Reply-To: <163189@nixpkgs.nixlore.dev>
References: <163189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163189/commits/b4d23589d9fc28013167f428a5cade0a4a7fe7e1
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/txt2tags/default.nix | 32 ++++++++--------------------
 pkgs/top-level/all-packages.nix      |  2 +-
 2 files changed, 10 insertions(+), 24 deletions(-)

diff --git a/pkgs/tools/text/txt2tags/default.nix b/pkgs/tools/text/txt2tags/default.nix
index 9f237066d7c1..deb9fa6d457b 100644
--- a/pkgs/tools/text/txt2tags/default.nix
+++ b/pkgs/tools/text/txt2tags/default.nix
@@ -1,34 +1,20 @@
-{ lib, stdenv, fetchurl, python2 }:
+{ lib, buildPythonApplication, fetchPypi, tox }:
 
-stdenv.mkDerivation rec {
-  version = "2.6";
+buildPythonApplication rec {
   pname = "txt2tags";
+  version = "3.7";
 
-  dontBuild = true;
-
-  # Python script, needs the interpreter
-  propagatedBuildInputs = [ python2 ];
-
-  installPhase = ''
-    mkdir -p "$out/bin"
-    mkdir -p "$out/share/doc"
-    mkdir -p "$out/share/man/man1/"
-    sed '1s|/usr/bin/env python|${python2}/bin/python|' < txt2tags > "$out/bin/txt2tags"
-    chmod +x "$out/bin/txt2tags"
-    gzip - < doc/manpage.man > "$out/share/man/man1/txt2tags.1.gz"
-    cp doc/userguide.pdf "$out/share/doc"
-    cp -r extras/ samples/ test/ "$out/share"
-  '';
-
-  src = fetchurl {
-    url = "http://txt2tags.googlecode.com/files/${pname}-${version}.tgz";
-    sha256 = "0p5hql559pk8v5dlzgm75yrcxwvz4z30f1q590yzng0ghvbnf530";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "12hpnvdy7dgarq6ini9jp7dp2zcmvpax04zbl3jb84kd423r75i7";
   };
 
+  checkInputs = [ tox ];
+
   meta = {
     homepage = "https://txt2tags.org/";
     description = "A KISS markup language";
-    license  = lib.licenses.gpl2;
+    license  = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ kovirobi ];
     platforms = with lib.platforms; unix;
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 590582487eb0..aedc4bec1508 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10644,7 +10644,7 @@ with pkgs;
 
   txt2man = callPackage ../tools/misc/txt2man { };
 
-  txt2tags = callPackage ../tools/text/txt2tags { };
+  txt2tags = python3.pkgs.callPackage ../tools/text/txt2tags { };
 
   txtw = callPackage ../tools/misc/txtw { };
 
