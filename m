From: "Sybrand Aarnoutse" <sybrand@neuralcoding.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/syncthing: add option to set GUI credentials
Date: Wed, 05 May 2021 15:25:48 +0000
Message-ID: <121811.patch.2cc1e9112e18@nixpkgs.nixlore.dev>
In-Reply-To: <121811@nixpkgs.nixlore.dev>
References: <121811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121811/commits/2cc1e9112e18a391082a0cce7747945bf4f37efc
X-GitHub-Login: syberant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #85336
---
 .../modules/services/networking/syncthing.nix | 28 ++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index 28348c7893a0..c042421e77ec 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -47,7 +47,10 @@ let
     # generate the new config by merging with the nixos config options
     NEW_CFG=$(echo "$OLD_CFG" | ${pkgs.jq}/bin/jq -s '.[] as $in | $in * {
       "devices": (${builtins.toJSON devices}${optionalString (! cfg.declarative.overrideDevices) " + $in.devices"}),
-      "folders": (${builtins.toJSON folders}${optionalString (! cfg.declarative.overrideFolders) " + $in.folders"})
+      "folders": (${builtins.toJSON folders}${optionalString (! cfg.declarative.overrideFolders) " + $in.folders"}),
+      ${optionalString (cfg.username != null && cfg.hashedPassword != null) ''
+        "gui": ($in.gui + {"user": "${cfg.username}", "password": "${cfg.hashedPassword}"}),
+      ''}
     }')
 
     # POST the new config to syncthing
@@ -349,6 +352,29 @@ in {
         '';
       };
 
+      username = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          Username used for logging into the GUI.
+          Uses imperative setup if set to null.
+        '';
+      };
+
+      hashedPassword = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          bcrypt hash of the password used for logging into the GUI.
+          Uses imperative setup if set to null.
+
+          To obtain the bcrypt hash of your password run:
+          $ nix-shell -p 'python3.withPackages (ps: with ps; [bcrypt])'
+          impure $ python -c 'import bcrypt; print(bcrypt.hashpw(b"PASSWORD", bcrypt.gensalt(rounds=15)).decode("ascii"))'
+        '';
+        # Source: https://unix.stackexchange.com/questions/307994/compute-bcrypt-hash-from-command-line
+      };
+
       systemService = mkOption {
         type = types.bool;
         default = true;
