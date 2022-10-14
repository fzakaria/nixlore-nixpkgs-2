From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gocd-server: add nixos test to passthru.tests
Date: Fri, 14 Oct 2022 22:21:42 +0000
Message-ID: <196060.patch.5d8650e38dab@nixpkgs.nixlore.dev>
In-Reply-To: <196060@nixpkgs.nixlore.dev>
References: <196060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196060/commits/5d8650e38dabf52b2f845f90c1f30aa35d699412
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/gocd-server/default.nix    | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/continuous-integration/gocd-server/default.nix b/pkgs/development/tools/continuous-integration/gocd-server/default.nix
index 63f538358602..6773b07cbc27 100644
--- a/pkgs/development/tools/continuous-integration/gocd-server/default.nix
+++ b/pkgs/development/tools/continuous-integration/gocd-server/default.nix
@@ -1,4 +1,9 @@
-{ lib, stdenv, fetchurl, unzip }:
+{ lib
+, stdenv
+, fetchurl
+, unzip
+, nixosTests
+}:
 
 stdenv.mkDerivation rec {
   pname = "gocd-server";
@@ -20,6 +25,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ unzip ];
 
+  passthru.tests = {
+    inherit (nixosTests) gocd-server;
+  };
+
   buildCommand = "
     unzip $src -d $out
     mv $out/go-server-${version} $out/go-server
