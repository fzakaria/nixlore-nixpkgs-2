From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.secp256k1:_0.4.0_=E2=86=92_0.4.1?=
Date: Thu, 08 Oct 2020 19:49:15 +0000
Message-ID: <100047.patch.112429f35066@nixpkgs.nixlore.dev>
In-Reply-To: <100047@nixpkgs.nixlore.dev>
References: <100047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100047/commits/112429f35066f10d1c05ffe011a8155a677a94d0
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/secp256k1/default.nix            | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/secp256k1/default.nix b/pkgs/development/ocaml-modules/secp256k1/default.nix
index ed60cb962730..aab98a9cc6b3 100644
--- a/pkgs/development/ocaml-modules/secp256k1/default.nix
+++ b/pkgs/development/ocaml-modules/secp256k1/default.nix
@@ -1,17 +1,19 @@
-{ stdenv, fetchFromGitHub, buildDunePackage, base, stdio, configurator, secp256k1 }:
+{ stdenv, fetchFromGitHub, buildDunePackage, base, stdio, dune-configurator, secp256k1 }:
 
-buildDunePackage {
+buildDunePackage rec {
   pname = "secp256k1";
-  version = "0.4.0";
+  version = "0.4.1";
+
+  useDune2 = true;
 
   src = fetchFromGitHub {
     owner = "dakk";
     repo = "secp256k1-ml";
-    rev = "42c04c93e2ed9596f6378676e944c8cfabfa69d7";
-    sha256 = "1zw2kgg181a9lj1m8z0ybijs8gw9w1kk990avh1bp9x8kc1asffg";
+    rev = version;
+    sha256 = "0jkd7mc5kynhg0b76dfk70pww97qsq2jbd991634i16xf8qja9fj";
   };
 
-  buildInputs = [ base stdio configurator secp256k1 ];
+  buildInputs = [ base stdio dune-configurator secp256k1 ];
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/dakk/secp256k1-ml";
