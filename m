From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/xonsh: enable by default if used as users.users.<name>.shell
Date: Sun, 24 Oct 2021 12:02:37 +0000
Message-ID: <142737.patch.d581eef5ca7d@nixpkgs.nixlore.dev>
In-Reply-To: <142737@nixpkgs.nixlore.dev>
References: <142737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142737/commits/d581eef5ca7db4367748efb36109eb0e62448caa
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/xonsh.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/xonsh.nix b/nixos/modules/programs/xonsh.nix
index 6e40db51cdb2..160140cc964c 100644
--- a/nixos/modules/programs/xonsh.nix
+++ b/nixos/modules/programs/xonsh.nix
@@ -1,6 +1,6 @@
 # This module defines global configuration for the xonsh.
 
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 
 with lib;
 
@@ -17,7 +17,7 @@ in
     programs.xonsh = {
 
       enable = mkOption {
-        default = false;
+        default = utils.usedAsShell "xonsh" config;
         description = ''
           Whether to configure xonsh as an interactive shell.
         '';
