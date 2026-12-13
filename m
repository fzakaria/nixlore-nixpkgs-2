From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbang: use versionCheckHook, fix PATH prefixing
Date: Sun, 13 Dec 2026 13:44:57 +0000
Message-ID: <601864.patch.2a3e42b54077@nixpkgs.nixlore.dev>
In-Reply-To: <601864@nixpkgs.nixlore.dev>
References: <601864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601864/commits/2a3e42b54077d14b243da735ef494cddfe3b7140
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Id37beb8d29a93afb32a9b4b7067682db6a6a6964
---
 pkgs/by-name/jb/jbang/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/jb/jbang/package.nix b/pkgs/by-name/jb/jbang/package.nix
index f5a18c5cc5d9..548f1c82a194 100644
--- a/pkgs/by-name/jb/jbang/package.nix
+++ b/pkgs/by-name/jb/jbang/package.nix
@@ -7,6 +7,7 @@
   bashNonInteractive,
   coreutils,
   curl,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -33,7 +34,7 @@ stdenv.mkDerivation rec {
     cp -r . $out
     wrapProgram $out/bin/jbang \
       --set JAVA_HOME ${jdk} \
-      --prefix PATH ${
+      --prefix PATH : ${
         lib.makeBinPath [
           (placeholder "out")
           coreutils
@@ -44,9 +45,10 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  installCheckPhase = ''
-    $out/bin/jbang --version 2>&1 | grep -q "${version}"
-  '';
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
 
   meta = {
     description = "Run java as scripts anywhere";
