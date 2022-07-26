From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] poke: fix cross-compilation
Date: Tue, 26 Jul 2022 08:34:25 +0000
Message-ID: <182937.patch.c360ada54cb2@nixpkgs.nixlore.dev>
In-Reply-To: <182937@nixpkgs.nixlore.dev>
References: <182937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182937/commits/c360ada54cb23b754a445f112d4158704202f891
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/poke/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
index 1bfd690dd24f..9bfc142b7d78 100644
--- a/pkgs/applications/editors/poke/default.nix
+++ b/pkgs/applications/editors/poke/default.nix
@@ -28,7 +28,10 @@ in stdenv.mkDerivation rec {
     sha256 = "sha256-hB4oWRfGc4zpgqaTDjDr6t7PsGVaedkYTxb4dqn+bkc=";
   };
 
-  outputs = [ "out" "dev" "info" "lib" "man" ];
+  outputs = [ "out" "dev" "info" "lib" ]
+  # help2man can't cross compile because it runs `poke --help` to
+  # generate the man page
+  ++ lib.optional (!isCross) "man";
 
   postPatch = ''
     patchShebangs .
@@ -38,9 +41,10 @@ in stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     gettext
-    help2man
     pkg-config
     texinfo
+  ] ++ lib.optionals (!isCross) [
+    help2man
   ] ++ lib.optionals guiSupport [
     makeWrapper
     tcl.tclPackageHook
