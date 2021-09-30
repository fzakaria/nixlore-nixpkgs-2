From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] less: enable in environment.nix rather than less.nix
Date: Thu, 30 Sep 2021 02:38:23 +0000
Message-ID: <139988.patch.fadc277973df@nixpkgs.nixlore.dev>
In-Reply-To: <139988@nixpkgs.nixlore.dev>
References: <139988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139988/commits/fadc277973dffc764eedae15b12ffa75da82e38f
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

per discussion in #139988
---
 nixos/modules/programs/environment.nix | 3 +++
 nixos/modules/programs/less.nix        | 5 +++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
index ea28d29ecea5..d552c751afd7 100644
--- a/nixos/modules/programs/environment.nix
+++ b/nixos/modules/programs/environment.nix
@@ -25,6 +25,9 @@ in
         XDG_CONFIG_DIRS = [ "/etc/xdg" ]; # needs to be before profile-relative paths to allow changes through environment.etc
       };
 
+    # since we set PAGER to this above, make sure it's installed
+    programs.less.enable = true;
+
     environment.profiles = mkAfter
       [ "/nix/var/nix/profiles/default"
         "/run/current-system/sw"
diff --git a/nixos/modules/programs/less.nix b/nixos/modules/programs/less.nix
index cbd0e886ee54..0b6b389aa14c 100644
--- a/nixos/modules/programs/less.nix
+++ b/nixos/modules/programs/less.nix
@@ -33,8 +33,9 @@ in
 
     programs.less = {
 
-      # since environment.nix sets PAGER=less, enable the less module by default
-      enable = mkEnableOption "less" // { default = true; };
+      # note that environment.nix sets PAGER=less, and
+      # therefore also enables this module
+      enable = mkEnableOption "less";
 
       configFile = mkOption {
         type = types.nullOr types.path;
