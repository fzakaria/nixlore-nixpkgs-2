From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] nixos: systemd-tmpfiles: use cfg shorthand
Date: Sun, 13 Mar 2022 16:07:41 +0000
Message-ID: <164016.patch.753b91170858@nixpkgs.nixlore.dev>
In-Reply-To: <164016@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016/commits/753b91170858ece27a1680ce3264d37f4034b51f
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/tmpfiles.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
index cb819bc0a15b..874246cb9c4b 100644
--- a/nixos/modules/system/boot/systemd/tmpfiles.nix
+++ b/nixos/modules/system/boot/systemd/tmpfiles.nix
@@ -1,6 +1,9 @@
 { config, lib, pkgs, utils, ... }:
+
 with lib;
+
 let
+  cfg = config.systemd.tmpfiles;
   systemd = config.systemd.package;
 in
 {
@@ -55,7 +58,7 @@ in
     environment.etc = {
       "tmpfiles.d".source = (pkgs.symlinkJoin {
         name = "tmpfiles.d";
-        paths = map (p: p + "/lib/tmpfiles.d") config.systemd.tmpfiles.packages;
+        paths = map (p: p + "/lib/tmpfiles.d") cfg.packages;
         postBuild = ''
           for i in $(cat $pathsPath); do
             (test -d "$i" && test $(ls "$i"/*.conf | wc -l) -ge 1) || (
@@ -94,7 +97,7 @@ in
           # This file is created automatically and should not be modified.
           # Please change the option ‘systemd.tmpfiles.rules’ instead.
 
-          ${concatStringsSep "\n" config.systemd.tmpfiles.rules}
+          ${concatStringsSep "\n" cfg.rules}
         '';
       })
     ];
