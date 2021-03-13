From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zerobin. nixos/zerobin: Drop due to being unmaintained
Date: Sat, 13 Mar 2021 20:50:47 +0000
Message-ID: <116245.patch.bd870e339a58@nixpkgs.nixlore.dev>
In-Reply-To: <116245@nixpkgs.nixlore.dev>
References: <116245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116245/commits/bd870e339a58d5d922c0780bb1c76650b62d6c3e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream states:
> This repo is unmaintained and outdated! Do not use this code anymore! ⚠️
---
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/services/networking/zerobin.nix | 102 ------------------
 .../python-modules/zerobin/default.nix        |  33 ------
 pkgs/top-level/python-packages.nix            |   2 -
 4 files changed, 138 deletions(-)
 delete mode 100644 nixos/modules/services/networking/zerobin.nix
 delete mode 100644 pkgs/development/python-modules/zerobin/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f226194efd56..aebf28216412 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -818,7 +818,6 @@
   ./services/networking/xl2tpd.nix
   ./services/networking/xrdp.nix
   ./services/networking/yggdrasil.nix
-  ./services/networking/zerobin.nix
   ./services/networking/zeronet.nix
   ./services/networking/zerotierone.nix
   ./services/networking/znc/default.nix
diff --git a/nixos/modules/services/networking/zerobin.nix b/nixos/modules/services/networking/zerobin.nix
deleted file mode 100644
index 78de246a816f..000000000000
--- a/nixos/modules/services/networking/zerobin.nix
+++ /dev/null
@@ -1,102 +0,0 @@
-{ config, pkgs, lib, ... }:
-with lib;
-let
-  cfg = config.services.zerobin;
-
-  zerobin_config = pkgs.writeText "zerobin-config.py" ''
-  PASTE_FILES_ROOT = "${cfg.dataDir}"
-  ${cfg.extraConfig}
-  '';
-
-in
-  {
-    options = {
-      services.zerobin = {
-        enable = mkEnableOption "0bin";
-
-        dataDir = mkOption {
-          type = types.str;
-          default = "/var/lib/zerobin";
-          description = ''
-          Path to the 0bin data directory
-          '';
-        };
-
-        user = mkOption {
-          type = types.str;
-          default = "zerobin";
-          description = ''
-          The user 0bin should run as
-          '';
-        };
-
-        group = mkOption {
-          type = types.str;
-          default = "zerobin";
-          description = ''
-          The group 0bin should run as
-          '';
-        };
-
-        listenPort = mkOption {
-          type = types.int;
-          default = 8000;
-          example = 1357;
-          description = ''
-          The port zerobin should listen on
-          '';
-        };
-
-        listenAddress = mkOption {
-          type = types.str;
-          default = "localhost";
-          example = "127.0.0.1";
-          description = ''
-          The address zerobin should listen to
-          '';
-        };
-
-        extraConfig = mkOption {
-          type = types.lines;
-          default = "";
-          example = ''
-          MENU = (
-          ('Home', '/'),
-          )
-          COMPRESSED_STATIC_FILE = True
-          '';
-          description = ''
-          Extra configuration to be appended to the 0bin config file
-          (see https://0bin.readthedocs.org/en/latest/en/options.html)
-          '';
-        };
-      };
-    };
-
-    config = mkIf (cfg.enable) {
-      users.users.${cfg.user} =
-      if cfg.user == "zerobin" then {
-        isSystemUser = true;
-        group = cfg.group;
-        home = cfg.dataDir;
-        createHome = true;
-      }
-      else {};
-      users.groups.${cfg.group} = {};
-
-      systemd.services.zerobin = {
-        enable = true;
-        after = [ "network.target" ];
-        wantedBy = [ "multi-user.target" ];
-        serviceConfig.ExecStart = "${pkgs.pythonPackages.zerobin}/bin/zerobin ${cfg.listenAddress} ${toString cfg.listenPort} false ${cfg.user} ${cfg.group} ${zerobin_config}";
-        serviceConfig.PrivateTmp="yes";
-        serviceConfig.User = cfg.user;
-        serviceConfig.Group = cfg.group;
-        preStart = ''
-          mkdir -p ${cfg.dataDir}
-          chown ${cfg.user} ${cfg.dataDir}
-        '';
-      };
-    };
-  }
-
diff --git a/pkgs/development/python-modules/zerobin/default.nix b/pkgs/development/python-modules/zerobin/default.nix
deleted file mode 100644
index 19d02a70496b..000000000000
--- a/pkgs/development/python-modules/zerobin/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, cherrypy
-, bottle
-, lockfile
-, clize
-}:
-
-buildPythonPackage {
-  pname = "zerobin";
-  version = "20160108";
-
-  src = fetchFromGitHub {
-    owner = "sametmax";
-    repo = "0bin";
-    rev = "7da1615";
-    sha256 = "1pzcwy454kn5216pvwjqzz311s6jbh7viw9s6kw4xps6f5h44bid";
-  };
-
-  propagatedBuildInputs = [ cherrypy bottle lockfile clize ];
-
-  # zerobin doesn't have any tests, but includes a copy of cherrypy which
-  # can wrongly fail the check phase.
-  doCheck = false;
-
-  meta = with lib; {
-    description = "A client side encrypted pastebin";
-    homepage = "https://0bin.net/";
-    license = licenses.wtfpl;
-  };
-
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7799b6356b39..eb6c4a64e5d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8772,8 +8772,6 @@ in {
 
   zeitgeist = (toPythonModule (pkgs.zeitgeist.override { python3 = python; })).py;
 
-  zerobin = callPackage ../development/python-modules/zerobin { };
-
   zeroc-ice = callPackage ../development/python-modules/zeroc-ice { };
 
   zeroconf = callPackage ../development/python-modules/zeroconf { };
