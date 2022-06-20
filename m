From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Revert "maintainer teams: check them in lib tests"
Date: Mon, 20 Jun 2022 23:27:20 +0000
Message-ID: <178382.patch.971a8e42db29@nixpkgs.nixlore.dev>
In-Reply-To: <178382@nixpkgs.nixlore.dev>
References: <178382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178382/commits/971a8e42db29c5830e3fc26abbdfdbcf436a7872
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ff38ee15c2762ffeacbfe19a259101c685429060.
---
 lib/tests/release.nix |  4 ----
 lib/tests/teams.nix   | 50 -------------------------------------------
 2 files changed, 54 deletions(-)
 delete mode 100644 lib/tests/teams.nix

diff --git a/lib/tests/release.nix b/lib/tests/release.nix
index b93a4236f91e..815841e0a8f3 100644
--- a/lib/tests/release.nix
+++ b/lib/tests/release.nix
@@ -11,10 +11,6 @@ pkgs.runCommand "nixpkgs-lib-tests" {
       inherit pkgs;
       lib = import ../.;
     })
-    (import ./teams.nix {
-      inherit pkgs;
-      lib = import ../.;
-    })
   ];
 } ''
     datadir="${pkgs.nix}/share"
diff --git a/lib/tests/teams.nix b/lib/tests/teams.nix
deleted file mode 100644
index 8a0a5d272634..000000000000
--- a/lib/tests/teams.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-# to run these tests:
-# nix-build nixpkgs/lib/tests/teams.nix
-# If it builds, all tests passed
-{ pkgs ? import ../.. {}, lib ? pkgs.lib }:
-
-let
-  inherit (lib) types;
-
-  teamModule = { config, ... }: {
-    options = {
-      shortName = lib.mkOption {
-        type = types.str;
-      };
-      scope = lib.mkOption {
-        type = types.str;
-      };
-      enableFeatureFreezePing = lib.mkOption {
-        type = types.bool;
-        default = false;
-      };
-      members = lib.mkOption {
-        type = types.listOf (types.submodule
-          (import ./maintainer-module.nix { inherit lib; })
-        );
-        default = [];
-      };
-      githubTeams = lib.mkOption {
-        type = types.listOf types.str;
-        default = [];
-      };
-    };
-  };
-
-  checkTeam = team: uncheckedAttrs:
-  let
-      prefix = [ "lib" "maintainer-team" team ];
-      checkedAttrs = (lib.modules.evalModules {
-        inherit prefix;
-        modules = [
-          teamModule
-          {
-            _file = toString ../../maintainers/team-list.nix;
-            config = uncheckedAttrs;
-          }
-        ];
-      }).config;
-  in checkedAttrs;
-
-  checkedTeams = lib.mapAttrs checkTeam lib.teams;
-in pkgs.writeTextDir "maintainer-teams.json" (builtins.toJSON checkedTeams)
