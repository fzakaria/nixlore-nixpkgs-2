From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] argbash: refactor
Date: Sat, 01 Apr 2023 02:51:58 +0000
Message-ID: <224161.patch.6a402f041c01@nixpkgs.nixlore.dev>
In-Reply-To: <224161@nixpkgs.nixlore.dev>
References: <224161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224161/commits/6a402f041c01589082f33f549eadb43323f5586e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, take maintenace to myself.
---
 .../tools/misc/argbash/default.nix            | 47 ++++++++++++-------
 1 file changed, 29 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/tools/misc/argbash/default.nix b/pkgs/development/tools/misc/argbash/default.nix
index 571050508146..1b157702b299 100644
--- a/pkgs/development/tools/misc/argbash/default.nix
+++ b/pkgs/development/tools/misc/argbash/default.nix
@@ -1,39 +1,50 @@
-{ lib, stdenv, fetchFromGitHub, autoconf, runtimeShell, python3Packages, makeWrapper }:
-
-stdenv.mkDerivation rec {
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoconf
+, makeWrapper
+, python3Packages
+, runtimeShell
+}:
+
+stdenv.mkDerivation (self: {
   pname = "argbash";
-
   version = "2.10.0";
 
   src = fetchFromGitHub {
     owner = "matejak";
     repo = "argbash";
-    rev = version;
-    sha256 = "1xdhpbnc0xjv6ydcm122hhdjcl77jhiqnccjfqjp3cd1lfmzvg8v";
+    rev = self.version;
+    hash = "sha256-G739q6OhsXEldpIxiyOU51AmG4RChMqaN1t2wOy6sPU=";
   };
 
-  sourceRoot = "source/resources";
-
   postPatch = ''
-    chmod -R +w ..
-    patchShebangs ..
-    substituteInPlace Makefile \
+    patchShebangs .
+    substituteInPlace resources/Makefile \
       --replace '/bin/bash' "${runtimeShell}"
   '';
 
-  nativeBuildInputs = [ autoconf python3Packages.docutils makeWrapper ];
+  nativeBuildInputs = [
+    autoconf
+    makeWrapper
+    python3Packages.docutils
+  ];
 
-  makeFlags = [ "PREFIX=$(out)" ];
+  makeFlags = [
+    "-C" "resources"
+    "PREFIX=$(out)"
+  ];
 
   postInstall = ''
     wrapProgram $out/bin/argbash \
       --prefix PATH : '${autoconf}/bin'
   '';
 
-  meta = with lib; {
-    description = "Bash argument parsing code generator";
+  meta = {
     homepage = "https://argbash.io/";
-    license = licenses.free; # custom license.  See LICENSE in source repo.
-    maintainers = with maintainers; [ rencire ];
+    description = "Bash argument parsing code generator";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.all;
   };
-}
+})
