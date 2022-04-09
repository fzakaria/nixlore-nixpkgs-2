From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/39] hasura-graphql-engine: mark as broken
Date: Sat, 09 Apr 2022 20:58:32 +0000
Message-ID: <168049.patch.ddbc061b4bd4@nixpkgs.nixlore.dev>
In-Reply-To: <168049@nixpkgs.nixlore.dev>
References: <168049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168049/commits/ddbc061b4bd47cbc78b4288693e23552b91b1f4e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`graphql-engine` and `graphql-parser` appear to need to be updated for
aeson-2.0.
---
 pkgs/development/misc/haskell/hasura/graphql-engine.nix | 5 +++++
 pkgs/development/misc/haskell/hasura/graphql-parser.nix | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/development/misc/haskell/hasura/graphql-engine.nix b/pkgs/development/misc/haskell/hasura/graphql-engine.nix
index 646c57671362..7e44cffe8939 100644
--- a/pkgs/development/misc/haskell/hasura/graphql-engine.nix
+++ b/pkgs/development/misc/haskell/hasura/graphql-engine.nix
@@ -96,4 +96,9 @@ mkDerivation {
   description = "GraphQL API over Postgres";
   license = lib.licenses.asl20;
   maintainers = with lib.maintainers; [ lassulus ];
+
+  # Needs to be updated for aeson-2.0
+  # https://github.com/hasura/graphql-engine/issues/8369
+  hydraPlatforms = lib.platforms.none;
+  broken = true;
 }
diff --git a/pkgs/development/misc/haskell/hasura/graphql-parser.nix b/pkgs/development/misc/haskell/hasura/graphql-parser.nix
index 70024ce732c4..5061fe4a2eca 100644
--- a/pkgs/development/misc/haskell/hasura/graphql-parser.nix
+++ b/pkgs/development/misc/haskell/hasura/graphql-parser.nix
@@ -29,4 +29,9 @@ mkDerivation {
   description = "A native Haskell GraphQL parser";
   license = lib.licenses.bsd3;
   maintainers = with lib.maintainers; [ lassulus ];
+
+  # Needs to be updated for aeson-2.0
+  # https://github.com/hasura/graphql-engine/issues/8369
+  hydraPlatforms = lib.platforms.none;
+  broken = true;
 }
