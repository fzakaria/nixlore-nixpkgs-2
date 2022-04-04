From: "Tomas Morstein" <nix@fooboo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] nixos/yottadb: init at version r1.34
Date: Mon, 04 Apr 2022 18:51:53 +0000
Message-ID: <167220.patch.cb1cf31bd069@nixpkgs.nixlore.dev>
In-Reply-To: <167220@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220/commits/cb1cf31bd069ac9a867799a3d3f57efb3bc7b436
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a new YottaDB module to SUID-wrap `gtmsecshr'
executable. This is required by YDB to operate correctly.

More details to be found in YottaDB's Admin and Ops Guide,
Appendix C, YottaDB Security Philosophy, gtmsecshr Exception:
  https://docs.yottadb.com/AdminOpsGuide/securityph.html#id5

YottaDB will require `programs.yottadb.enable` to be `true`
for most of its functionality.
---
 nixos/modules/module-list.nix      |  1 +
 nixos/modules/programs/yottadb.nix | 20 ++++++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 nixos/modules/programs/yottadb.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7364d8c598db..c300b80a6809 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -344,6 +344,7 @@
   ./programs/yazi.nix
   ./programs/ydotool.nix
   ./programs/yubikey-touch-detector.nix
+  ./programs/yottadb.nix
   ./programs/zmap.nix
   ./programs/zsh/oh-my-zsh.nix
   ./programs/zsh/zsh-autoenv.nix
diff --git a/nixos/modules/programs/yottadb.nix b/nixos/modules/programs/yottadb.nix
new file mode 100644
index 000000000000..9869d8c1526d
--- /dev/null
+++ b/nixos/modules/programs/yottadb.nix
@@ -0,0 +1,20 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+let
+  cfg = config.programs.yottadb;
+in {
+  options.programs.yottadb = {
+    enable = mkEnableOption "YottaDB";
+  };
+
+  config = mkIf cfg.enable {
+      environment.systemPackages = [ pkgs.yottadb ];
+      security.wrappers.gtmsecshr = {
+        setuid = true;
+        owner = "root";
+        group = "root";
+        source = "${pkgs.yottadb}/dist/gtmsecshr.nosuid";
+      };
+  };
+}
