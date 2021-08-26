From: "workflow" <4farlion@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Canonical changes
Date: Thu, 26 Aug 2021 11:29:11 +0000
Message-ID: <135778.patch.41801e346d01@nixpkgs.nixlore.dev>
In-Reply-To: <135778@nixpkgs.nixlore.dev>
References: <135778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135778/commits/41801e346d0175372c906f75c782eb20e706199f
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/rover/default.nix | 16 ++++++----------
 pkgs/development/web/rover/etag.id     |  1 -
 2 files changed, 6 insertions(+), 11 deletions(-)
 delete mode 100644 pkgs/development/web/rover/etag.id

diff --git a/pkgs/development/web/rover/default.nix b/pkgs/development/web/rover/default.nix
index ccc457115d53..2f15a7ccab94 100644
--- a/pkgs/development/web/rover/default.nix
+++ b/pkgs/development/web/rover/default.nix
@@ -12,7 +12,7 @@ let
   # The build fetches this dynamically from https://graphql.api.apollographql.com/api/schema
   apolloSchema = builtins.readFile ./schema.graphql;
   # The build fetches this from the headers of https://graphql.api.apollographql.com/api/schema
-  etagId = builtins.readFile ./etag.id;
+  etagId = "a7252784c3d195f1ffec315fb8b1481cfba06c7943fe9020ab8df2aafd4d479e";
 in
 rustPlatform.buildRustPackage rec {
   pname = "rover";
@@ -29,14 +29,11 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [ openssl ] ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
 
   # Put schema in place that would otherwise be dynamically fetched during the build
-  preBuildPhase = [
-    ''
-      mkdir -p crates/rover-client/.schema
-      cat $apolloSchemaPath > crates/rover-client/.schema/schema.graphql
-      echo ${etagId} > crates/rover-client/.schema/etag.id
-    ''
-  ];
-  preBuildPhases = [ "preBuildPhase" ];
+  preBuild = ''
+    mkdir -p crates/rover-client/.schema
+    cp $apolloSchemaPath crates/rover-client/.schema/schema.graphql
+    echo ${etagId} > crates/rover-client/.schema/etag.id
+  '';
   inherit apolloSchema;
   passAsFile = [ "apolloSchema" ];
   patches = [ ./patches/disable-dynamic-schema-fetching.patch ];
@@ -57,6 +54,5 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/apollographql/rover/blob/main/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ farlion edude03 ];
-    platforms = platforms.all;
   };
 }
diff --git a/pkgs/development/web/rover/etag.id b/pkgs/development/web/rover/etag.id
deleted file mode 100644
index 7bc9b368511b..000000000000
--- a/pkgs/development/web/rover/etag.id
+++ /dev/null
@@ -1 +0,0 @@
-a7252784c3d195f1ffec315fb8b1481cfba06c7943fe9020ab8df2aafd4d479e
