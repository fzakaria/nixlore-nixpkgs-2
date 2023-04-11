From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] ocamlPackages.junit: use Dune 3
Date: Tue, 11 Apr 2023 05:00:43 +0000
Message-ID: <225681.patch.bed82a9b5029@nixpkgs.nixlore.dev>
In-Reply-To: <225681@nixpkgs.nixlore.dev>
References: <225681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225681/commits/bed82a9b5029883473d2c6e6b97f23b1c907790b
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/junit/alcotest.nix | 3 ++-
 pkgs/development/ocaml-modules/junit/default.nix  | 2 +-
 pkgs/development/ocaml-modules/junit/ounit.nix    | 3 ++-
 3 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/junit/alcotest.nix b/pkgs/development/ocaml-modules/junit/alcotest.nix
index 85abaf7f872b..6bcdbab33498 100644
--- a/pkgs/development/ocaml-modules/junit/alcotest.nix
+++ b/pkgs/development/ocaml-modules/junit/alcotest.nix
@@ -3,7 +3,8 @@
 buildDunePackage ({
   pname = "junit_alcotest";
 
-  inherit (junit) src version meta useDune2;
+  inherit (junit) src version meta;
+  duneVersion = "3";
 
   propagatedBuildInputs = [
     junit
diff --git a/pkgs/development/ocaml-modules/junit/default.nix b/pkgs/development/ocaml-modules/junit/default.nix
index 4c1df880ec86..cd33ae2f7f5b 100644
--- a/pkgs/development/ocaml-modules/junit/default.nix
+++ b/pkgs/development/ocaml-modules/junit/default.nix
@@ -14,7 +14,7 @@ buildDunePackage (rec {
     tyxml
   ];
 
-  useDune2 = true;
+  duneVersion = "3";
   doCheck = true;
 
   meta = with lib; {
diff --git a/pkgs/development/ocaml-modules/junit/ounit.nix b/pkgs/development/ocaml-modules/junit/ounit.nix
index 5f261b07236f..c7d53ecc4f50 100644
--- a/pkgs/development/ocaml-modules/junit/ounit.nix
+++ b/pkgs/development/ocaml-modules/junit/ounit.nix
@@ -3,7 +3,8 @@
 buildDunePackage ({
   pname = "junit_ounit";
 
-  inherit (junit) src version meta useDune2;
+  inherit (junit) src version meta;
+  duneVersion = "3";
 
   propagatedBuildInputs = [
     junit
