From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ocamlPackages.csexp: add liquidsoap as reverse dependency to passthru.tests
Date: Sat, 25 Mar 2023 15:23:49 +0000
Message-ID: <223084.patch.8d0242209333@nixpkgs.nixlore.dev>
In-Reply-To: <223084@nixpkgs.nixlore.dev>
References: <223084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223084/commits/8d02422093330569723b92dbad086f803b2f081a
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/csexp/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/csexp/default.nix b/pkgs/development/ocaml-modules/csexp/default.nix
index 4f72a3c09544..e81962780751 100644
--- a/pkgs/development/ocaml-modules/csexp/default.nix
+++ b/pkgs/development/ocaml-modules/csexp/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, buildDunePackage }:
+{ lib, fetchurl, buildDunePackage, liquidsoap }:
 
 buildDunePackage rec {
   pname = "csexp";
@@ -11,6 +11,10 @@ buildDunePackage rec {
 
   minimalOCamlVersion = "4.03";
 
+  passthru.tests = {
+    inherit liquidsoap;
+  };
+
   meta = with lib; {
     description = "Minimal support for Canonical S-expressions";
     homepage = "https://github.com/ocaml-dune/csexp";
