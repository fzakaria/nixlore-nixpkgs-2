From: "Robert Scott" <robert.scott@digital.cabinet-office.gov.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform_0_12: add patch with fix for macos mojave when built with go 1.14
Date: Wed, 09 Sep 2020 16:05:03 +0000
Message-ID: <97557.patch.6e9eedf268c9@nixpkgs.nixlore.dev>
In-Reply-To: <97557@nixpkgs.nixlore.dev>
References: <97557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97557/commits/6e9eedf268c9ac02f1887a1d76389a5dca6e8ade
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise we get a crash on startup
---
 .../networking/cluster/terraform/default.nix             | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index 5c1319486497..0cde48fbc252 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, buildEnv, buildGoPackage, fetchFromGitHub, makeWrapper
-, runCommand, writeText, terraform-providers }:
+, runCommand, writeText, terraform-providers, fetchpatch }:
 
 let
   goPackagePath = "github.com/hashicorp/terraform";
@@ -114,7 +114,12 @@ in rec {
   terraform_0_12 = pluggable (generic {
     version = "0.12.20";
     sha256 = "1k94iwhdvp1ifg9w7y26cl89ihki2w9kxv8mz06pp9bnfwfw67x5";
-    patches = [ ./provider-path.patch ];
+    patches = [ ./provider-path.patch ]
+      ++ lib.optional stdenv.isDarwin (fetchpatch {
+        name = "go1.14-mojave.patch";
+        url = "https://github.com/hashicorp/terraform/pull/24562.patch";
+        sha256 = "1k70kk4hli72x8gza6fy3vpckdm3sf881w61fmssrah3hgmfmbrs";
+      });
     passthru = { inherit plugins; };
   });
 
