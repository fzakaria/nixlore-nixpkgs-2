From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/zsh: enable by default if used as users.users.<name>.shell
Date: Sun, 24 Oct 2021 12:02:36 +0000
Message-ID: <142737.patch.abb7afecfb99@nixpkgs.nixlore.dev>
In-Reply-To: <142737@nixpkgs.nixlore.dev>
References: <142737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142737/commits/abb7afecfb99973bb184b51f313dc8f8bcec5374
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/zsh/zsh.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index dc6c958ca88b..8dd5d71ba8a9 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -1,6 +1,6 @@
 # This module defines global configuration for the zshell.
 
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 
 with lib;
 
@@ -42,7 +42,7 @@ in
     programs.zsh = {
 
       enable = mkOption {
-        default = false;
+        default = utils.usedAsShell "zsh" config;
         description = ''
           Whether to configure zsh as an interactive shell. To enable zsh for
           a particular user, use the <option>users.users.&lt;name?&gt;.shell</option>
