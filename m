From: "Timothy Stott" <stott.timothy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terraform: provider test
Date: Mon, 19 Oct 2020 10:06:21 +0000
Message-ID: <101060.patch.2cd0c74f0b37@nixpkgs.nixlore.dev>
In-Reply-To: <101060@nixpkgs.nixlore.dev>
References: <101060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101060/commits/2cd0c74f0b37b9da53ccc6509ceb9bbb7d0d3441
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform/default.nix  | 24 ++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index b28910d440e3..1c659a056132 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -1,5 +1,6 @@
-{ stdenv, lib, buildEnv, buildGoPackage, fetchFromGitHub, makeWrapper, coreutils
-, runCommand, runtimeShell, writeText, terraform-providers, fetchpatch }:
+{ pkgs, stdenv, lib, buildEnv, buildGoPackage, fetchFromGitHub, makeWrapper
+, coreutils, runCommand, runtimeShell, writeText, terraform-providers
+, fetchpatch, nixosTests }:
 
 let
   goPackagePath = "github.com/hashicorp/terraform";
@@ -164,7 +165,24 @@ in rec {
     version = "0.13.4";
     sha256 = "1yvcz14q82v9jq4b9knn6wgnhlhrsz2ncvxv4lh9y1avn56chsqc";
     patches = [ ./provider-path.patch ];
-    passthru = { inherit plugins; };
+    passthru = {
+      inherit plugins;
+
+      tests = {
+        terraform-providers-init = let
+          mainTf = writeText "main.tf" ''
+            resource "random_id" "test" {}
+          '';
+          terraform = pkgs.terraform_0_13.withPlugins (p: [ p.random ]);
+          test = runCommand "terraform-plugin-test" {
+            buildInputs = [ terraform ];
+          } ''
+
+            exit 3
+          '';
+        in test;
+      };
+    };
   });
 
   # Tests that the plugins are being used. Terraform looks at the specific
