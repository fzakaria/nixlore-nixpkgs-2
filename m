From: "workflow" <4farlion@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Import Security instead of fully qualifying it
Date: Thu, 26 Aug 2021 11:29:13 +0000
Message-ID: <135778.patch.babbdbb2859b@nixpkgs.nixlore.dev>
In-Reply-To: <135778@nixpkgs.nixlore.dev>
References: <135778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135778/commits/babbdbb2859be8949249cd17c22168a3b581c7a3
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/rover/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/web/rover/default.nix b/pkgs/development/web/rover/default.nix
index ea1113f8431b..787027a003f9 100644
--- a/pkgs/development/web/rover/default.nix
+++ b/pkgs/development/web/rover/default.nix
@@ -13,6 +13,7 @@ let
   apolloSchema = builtins.readFile ./schema.graphql;
   # The build fetches this from the headers of https://graphql.api.apollographql.com/api/schema
   etagId = "a7252784c3d195f1ffec315fb8b1481cfba06c7943fe9020ab8df2aafd4d479e";
+  inherit (darwin.apple_sdk.frameworks) Security;
 in
 rustPlatform.buildRustPackage rec {
   pname = "rover";
@@ -26,7 +27,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   nativeBuildInputs = [ perl pkg-config ];
-  buildInputs = [ openssl ] ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
+  buildInputs = [ openssl ] ++ lib.optional stdenv.isDarwin Security;
 
   # Put schema in place that would otherwise be dynamically fetched during the build
   preBuild = ''
