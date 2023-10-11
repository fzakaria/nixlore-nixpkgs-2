From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/security/bubblewrap: init
Date: Wed, 11 Oct 2023 10:00:35 +0000
Message-ID: <260404.patch.f6c618f5a6f4@nixpkgs.nixlore.dev>
In-Reply-To: <260404@nixpkgs.nixlore.dev>
References: <260404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260404/commits/f6c618f5a6f47a04a87bbbf12d3862d20cfbb172
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's have a single convenient way to create the bwrap wrapper.
---
 nixos/modules/module-list.nix         |  1 +
 nixos/modules/security/bubblewrap.nix | 29 +++++++++++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 nixos/modules/security/bubblewrap.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3e814300f19f..1f0ad12fdcbe 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -293,6 +293,7 @@
   ./security/apparmor.nix
   ./security/audit.nix
   ./security/auditd.nix
+  ./security/bubblewrap.nix
   ./security/ca.nix
   ./security/chromium-suid-sandbox.nix
   ./security/dhparams.nix
diff --git a/nixos/modules/security/bubblewrap.nix b/nixos/modules/security/bubblewrap.nix
new file mode 100644
index 000000000000..5ff433de32bd
--- /dev/null
+++ b/nixos/modules/security/bubblewrap.nix
@@ -0,0 +1,29 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.security.bubblewrap;
+in {
+  options.security.bubblewrap = {
+    allowSetuid = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Whether to set up a setuid wrapper for bubblewrap, a sandboxing solution.
+
+        This is primarily useful for running packages using `buildFHSEnv` without user remapping,
+        which allows other setuid executables to work inside the sandbox.
+      '';
+    };
+
+    package = lib.mkPackageOptionMD pkgs "bubblewrap" {};
+  };
+
+  config = lib.mkIf cfg.allowSetuid {
+    security.wrappers.bwrap = {
+      setuid = true;
+      owner = "root";
+      group = "root";
+      source = "${cfg.package}/bin/bwrap";
+    };
+  };
+}
