From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] uasm: add testVersion
Date: Mon, 18 Apr 2022 21:37:26 +0000
Message-ID: <169232.patch.e277cf18e20f@nixpkgs.nixlore.dev>
In-Reply-To: <169232@nixpkgs.nixlore.dev>
References: <169232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169232/commits/e277cf18e20f40b69a8a54af183b8218a7daa74a
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/uasm/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/uasm/default.nix b/pkgs/development/compilers/uasm/default.nix
index a08e232c962e..7356175c87c4 100644
--- a/pkgs/development/compilers/uasm/default.nix
+++ b/pkgs/development/compilers/uasm/default.nix
@@ -1,4 +1,10 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, testVersion
+, uasm
+}:
 
 stdenv.mkDerivation rec {
   pname = "uasm";
@@ -41,6 +47,12 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.tests.version = testVersion {
+    package = uasm;
+    command = "uasm -h";
+    version = "v${version}";
+  };
+
   meta = with lib; {
     homepage = "http://www.terraspace.co.uk/uasm.html";
     description = "A free MASM-compatible assembler based on JWasm";
