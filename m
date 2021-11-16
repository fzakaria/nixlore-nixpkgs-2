From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ueforth: implement PR feedback
Date: Tue, 16 Nov 2021 12:03:55 +0000
Message-ID: <146235.patch.3ebae8161d26@nixpkgs.nixlore.dev>
In-Reply-To: <146235@nixpkgs.nixlore.dev>
References: <146235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146235/commits/3ebae8161d26272a6a80318d50b2d8deec38192c
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ueforth/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/ueforth/default.nix b/pkgs/development/interpreters/ueforth/default.nix
index 25aeb4ea03e5..4ccb943ea944 100644
--- a/pkgs/development/interpreters/ueforth/default.nix
+++ b/pkgs/development/interpreters/ueforth/default.nix
@@ -1,15 +1,14 @@
 { lib, stdenv, fetchFromGitHub
 , nodejs, python
 }:
-let
-  REVISION = "830e6b40d7d3a4c67302c65359c4989e2ff5a5de";
-in stdenv.mkDerivation {
-  name = "ueforth";
-  inherit REVISION;
+
+stdenv.mkDerivation rec {
+  pname = "ueforth";
+  version = "unstable-2021-09-20";
   src = fetchFromGitHub {
     owner = "flagxor";
     repo = "eforth";
-    rev = REVISION;
+    rev = "830e6b40d7d3a4c67302c65359c4989e2ff5a5de";
     sha256 = "0xc5s3vyq3h5xjkvdxrq3fklg6pq1xsq7gy1p7aih937x4vcrlgh";
   };
 
@@ -17,13 +16,13 @@ in stdenv.mkDerivation {
     sourceRoot=$sourceRoot/ueforth
   '';
 
-  patchPhase = ''
+  postPatch = ''
     sed -i 's_/usr/bin/env nodejs_${nodejs}/bin/node_' **/*.js
     sed -i 's_/usr/bin/env python_${python}/bin/python_' **/*.py
   '';
 
   buildPhase = ''
-    make "REVISION=$REVISION" out/posix/ueforth
+    make "REVISION=${src.rev}" out/posix/ueforth
   '';
 
   installPhase = ''
