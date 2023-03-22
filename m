From: "Martin Puppe" <dev@mpuppe.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/yggdrasil: support HJSON files as configFile
Date: Wed, 22 Mar 2023 19:19:11 +0000
Message-ID: <222595.patch.7e6cfa526cee@nixpkgs.nixlore.dev>
In-Reply-To: <222595@nixpkgs.nixlore.dev>
References: <222595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222595/commits/7e6cfa526cee9f0fa8e7ef960d9ddefc666e2db6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yggdrasil uses HJSON as its configuration file format. The NixOS module
meanwhile only supports pure JSON. This commit adds support for HJSON
files.

(cherry picked from commit cf8b1fb85ecf75b836b881dc5a50dd1f88926d2a)
---
 nixos/modules/services/networking/yggdrasil.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
index ba588812fe33..c5ef4d9bad61 100644
--- a/nixos/modules/services/networking/yggdrasil.nix
+++ b/nixos/modules/services/networking/yggdrasil.nix
@@ -62,8 +62,8 @@ in
         default = null;
         example = "/run/keys/yggdrasil.conf";
         description = lib.mdDoc ''
-          A file which contains JSON configuration for yggdrasil.
-          See the {option}`settings` option for more information.
+          A file which contains JSON or HJSON configuration for yggdrasil. See
+          the {option}`settings` option for more information.
 
           Note: This file must not be larger than 1 MB because it is passed to
           the yggdrasil process via systemd‘s LoadCredential mechanism. For
@@ -125,8 +125,11 @@ in
   };
 
   config = mkIf cfg.enable (
-    let binYggdrasil = cfg.package + "/bin/yggdrasil";
-    in {
+    let
+      binYggdrasil = "${cfg.package}/bin/yggdrasil";
+      binHjson = "${pkgs.hjson-go}/bin/hjson-cli";
+    in
+    {
       assertions = [{
         assertion = config.networking.enableIPv6;
         message = "networking.enableIPv6 must be true for yggdrasil to work";
@@ -171,7 +174,7 @@ in
             + (lib.optionalString settingsProvided
               "'${builtins.toJSON cfg.settings}'")
             + (lib.optionalString configFileProvided
-              "$(cat \"$CREDENTIALS_DIRECTORY/yggdrasil.conf\")")
+              "$(${binHjson} -c \"$CREDENTIALS_DIRECTORY/yggdrasil.conf\")")
             + (lib.optionalString cfg.persistentKeys "$(cat ${keysPath})")
             + " | ${pkgs.jq}/bin/jq -s add | ${binYggdrasil} -normaliseconf -useconf"
           else
