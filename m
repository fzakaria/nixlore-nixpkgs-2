From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] factorio: fix review comments
Date: Mon, 31 Oct 2022 20:00:19 +0000
Message-ID: <198835.patch.5faeb3ba2db1@nixpkgs.nixlore.dev>
In-Reply-To: <198835@nixpkgs.nixlore.dev>
References: <198835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198835/commits/5faeb3ba2db1f599ab55d48dddf4f1ff54eaa47f
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/factorio.nix | 4 +++-
 pkgs/games/factorio/utils.nix             | 4 ++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
index 0dcd5b1cebdb..1b2f5bd840b5 100644
--- a/nixos/modules/services/games/factorio.nix
+++ b/nixos/modules/services/games/factorio.nix
@@ -140,7 +140,9 @@ in
         type = types.nullOr types.path;
         default = null;
         description = lib.mdDoc ''
-        Mods settings can be changed by specifying a dat file.
+          Mods settings can be changed by specifying a dat file, in the [mod
+          settings file
+          format](https://wiki.factorio.com/Mod_settings_file_format).
         '';
       };
       game-name = mkOption {
diff --git a/pkgs/games/factorio/utils.nix b/pkgs/games/factorio/utils.nix
index 86b0b2f85104..d2b52ae48366 100644
--- a/pkgs/games/factorio/utils.nix
+++ b/pkgs/games/factorio/utils.nix
@@ -18,9 +18,9 @@ with lib;
           # NB: there will only ever be a single zip file in each mod derivation's output dir
           ln -s $modDrv/*.zip $out
         done
-      '' + (if modsDatFile != null then ''
+      '' + (lib.optionalString (modsDatFile != null) ''
        cp ${modsDatFile} $out/mod-settings.dat
-      '' else "");
+      '');
     };
 
     modDrv = { allRecommendedMods, allOptionalMods }:
