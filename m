From: "Lyle Mantooth" <lyle@menteeth.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] hex: use mix from pkgsBuildHost to build
Date: Tue, 21 Mar 2023 18:32:37 +0000
Message-ID: <222407.patch.8ffccc068a7b@nixpkgs.nixlore.dev>
In-Reply-To: <222407@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407/commits/8ffccc068a7ba2fb9cb5c8714391595cdc814428
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/hex/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
index 75d44154d76e..10f95d12a02e 100644
--- a/pkgs/development/beam-modules/hex/default.nix
+++ b/pkgs/development/beam-modules/hex/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   writeText,
   elixir,
+  pkgsBuildHost,
 }:
 
 let
@@ -40,7 +41,7 @@ let
         export HEX_OFFLINE=1
         export HEX_HOME=./
         export MIX_ENV=prod
-        mix compile
+        ${pkgsBuildHost.beam_minimal.packages.erlang.elixir}/bin/mix compile
         runHook postBuild
       '';
 
