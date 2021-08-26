From: "workflow" <4farlion@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Move Security import to top-level
Date: Thu, 26 Aug 2021 11:29:14 +0000
Message-ID: <135778.patch.d27aa5d17543@nixpkgs.nixlore.dev>
In-Reply-To: <135778@nixpkgs.nixlore.dev>
References: <135778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135778/commits/d27aa5d1754384715f269af0613e957ecfeedcd0
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/rover/default.nix | 3 +--
 pkgs/top-level/all-packages.nix        | 4 +++-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/web/rover/default.nix b/pkgs/development/web/rover/default.nix
index 787027a003f9..f4ceff3d8537 100644
--- a/pkgs/development/web/rover/default.nix
+++ b/pkgs/development/web/rover/default.nix
@@ -4,7 +4,7 @@
 , perl
 , openssl
 , pkg-config
-, darwin
+, Security
 , stdenv
 }:
 
@@ -13,7 +13,6 @@ let
   apolloSchema = builtins.readFile ./schema.graphql;
   # The build fetches this from the headers of https://graphql.api.apollographql.com/api/schema
   etagId = "a7252784c3d195f1ffec315fb8b1481cfba06c7943fe9020ab8df2aafd4d479e";
-  inherit (darwin.apple_sdk.frameworks) Security;
 in
 rustPlatform.buildRustPackage rec {
   pname = "rover";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 810e2963ad3d..a3eafdcdad1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15059,7 +15059,9 @@ with pkgs;
 
   rolespec = callPackage ../development/tools/misc/rolespec { };
 
-  rover = callPackage ../development/web/rover { };
+  rover = callPackage ../development/web/rover { 
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
 
   rr = callPackage ../development/tools/analysis/rr { };
   rr-unstable = callPackage ../development/tools/analysis/rr/unstable.nix { }; # This is a temporary attribute, please see the corresponding file for details.
