From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] less: enable by default and set LESS=-R via lesskey
Date: Thu, 30 Sep 2021 02:38:21 +0000
Message-ID: <139988.patch.588bea488af9@nixpkgs.nixlore.dev>
In-Reply-To: <139988@nixpkgs.nixlore.dev>
References: <139988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139988/commits/588bea488af928e932f03e4e26ff2bd7efdc9564
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* since we set PAGER=less, programs.less.enable should default to
  true.

* some programs, notably git, set a custom LESS environment if none is
  present.  using the lesskey mechanism to set LESS=-R lets such
  programs continue to run less as they see fit.

This reverts commit 0e7b4e60a846af1d4487ebe1218f8e07fffaa89b.
---
 nixos/modules/programs/environment.nix | 3 ++-
 nixos/modules/programs/less.nix        | 7 +++++--
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
index 39010323f61e..ea28d29ecea5 100644
--- a/nixos/modules/programs/environment.nix
+++ b/nixos/modules/programs/environment.nix
@@ -18,8 +18,9 @@ in
 
     environment.variables =
       { NIXPKGS_CONFIG = "/etc/nix/nixpkgs-config.nix";
+        # note: many programs exec() this directly, so default options for less must not
+        # be specified here; do so in the default value of programs.less.envVariables instead
         PAGER = mkDefault "less";
-        LESS = mkDefault "-R";
         EDITOR = mkDefault "nano";
         XDG_CONFIG_DIRS = [ "/etc/xdg" ]; # needs to be before profile-relative paths to allow changes through environment.etc
       };
diff --git a/nixos/modules/programs/less.nix b/nixos/modules/programs/less.nix
index 09cb6030e661..b3451f800f14 100644
--- a/nixos/modules/programs/less.nix
+++ b/nixos/modules/programs/less.nix
@@ -35,7 +35,8 @@ in
 
     programs.less = {
 
-      enable = mkEnableOption "less";
+      # since environment.nix sets PAGER=less, enable the less module by default
+      enable = mkEnableOption "less" // { default = true; };
 
       configFile = mkOption {
         type = types.nullOr types.path;
@@ -81,7 +82,9 @@ in
 
       envVariables = mkOption {
         type = types.attrsOf types.str;
-        default = {};
+        default = {
+          LESS = "-R";
+        };
         example = {
           LESS = "--quit-if-one-screen";
         };
