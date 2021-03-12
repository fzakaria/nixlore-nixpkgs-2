From: "zseri" <zseri.devel@ytrizja.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/programs.zs-apc-spdu: init
Date: Fri, 12 Mar 2021 01:37:22 +0000
Message-ID: <116015.patch.744fd84d7fbb@nixpkgs.nixlore.dev>
In-Reply-To: <116015@nixpkgs.nixlore.dev>
References: <116015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116015/commits/744fd84d7fbbcfc49fe75a96c8c7d85ff9778d09
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configuration example (fences are not part of the example):

```
apc 192.168.0.100

:host1
host 192.168.0.1
outlets 2

:host2
host 192.168.0.2
outlets 3 4
```
---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/zs-apc-spdu.nix        | 72 +++++++++++++++++++
 .../networking/zs-apc-spdu-ctl/default.nix    |  1 -
 3 files changed, 73 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/programs/zs-apc-spdu.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ca7898687b8b..742ed6762b21 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -193,6 +193,7 @@
   ./programs/xwayland.nix
   ./programs/yabar.nix
   ./programs/zmap.nix
+  ./programs/zs-apc-spdu.nix
   ./programs/zsh/oh-my-zsh.nix
   ./programs/zsh/zsh.nix
   ./programs/zsh/zsh-autoenv.nix
diff --git a/nixos/modules/programs/zs-apc-spdu.nix b/nixos/modules/programs/zs-apc-spdu.nix
new file mode 100644
index 000000000000..5f8679d8559f
--- /dev/null
+++ b/nixos/modules/programs/zs-apc-spdu.nix
@@ -0,0 +1,72 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.zs-apc-spdu;
+
+  hostOptions = {
+    host = mkOption {
+      type = types.str;
+      description = "Set the hostname or IP address of host";
+    };
+
+    apc = mkOption {
+      type = types.str;
+      default = "";
+      description = "Set the APC for this host";
+    };
+
+    outlets = mkOption {
+      type = with types; listOf ints.u8;
+      description = "Set the list of APC outlets which belong to this host";
+    };
+  };
+
+  optSetApc = apc: optionalString (apc != "") "apc ${apc}\n";
+  fmt_outlets = { outlets, ... }: concatStringsSep " " (builtins.map toString outlets);
+
+in {
+  meta.maintainers = with maintainers; [ zseri ];
+
+  options.programs.zs-apc-spdu = {
+    defaultApc = mkOption {
+      type = types.str;
+      default = "";
+      description = ''
+        Set the default APC for all hosts in the default config for
+        <command>zs-apc-spdu-ctl</command>.
+      '';
+    };
+
+    hosts = mkOption {
+      type = with types; attrsOf (submodule { options = hostOptions; });
+      default = {};
+      description = ''
+        Set the default map of hosts. If empty, no config will be generated.
+        The key is the name which can be given to
+        <command>zs-apc-spdu-ctl</command> on the command line.
+      '';
+    };
+  };
+
+  config = mkIf (cfg.hosts != {}) {
+    environment.systemPackages = [ pkgs.zs-apc-spdu-ctl ];
+
+    environment.etc."zs-apc-spdu.conf" = {
+      text = (optSetApc cfg.defaultApc)
+        + (concatStringsSep "\n\n"
+            (mapAttrsToList (key: value: ''
+              :${key}
+              host ${value.host}
+              ${optSetApc value.apc}outlets ${fmt_outlets value}
+            '') cfg.hosts)
+          );
+
+      # may contain sensitive information
+      # the user should set an appropriate group
+      mode = mkDefault "0440";
+      group = mkDefault "wheel";
+    };
+  };
+}
diff --git a/pkgs/tools/networking/zs-apc-spdu-ctl/default.nix b/pkgs/tools/networking/zs-apc-spdu-ctl/default.nix
index 1a3d3ed7a355..91bb124f3673 100644
--- a/pkgs/tools/networking/zs-apc-spdu-ctl/default.nix
+++ b/pkgs/tools/networking/zs-apc-spdu-ctl/default.nix
@@ -7,7 +7,6 @@
 , stdenv
 }:
 
-# TODO: add a services entry for the /etc/zs-apc-spdu.conf file
 stdenv.mkDerivation rec {
   pname = "zs-apc-spdu-ctl";
   version = "0.0.2";
