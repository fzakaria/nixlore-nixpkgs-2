From: "Norbert Melzer" <timmelzer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-gc: add `perUser` option
Date: Thu, 12 Oct 2023 08:01:43 +0000
Message-ID: <260620.patch.10ec045f1dc8@nixpkgs.nixlore.dev>
In-Reply-To: <260620@nixpkgs.nixlore.dev>
References: <260620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260620/commits/10ec045f1dc82c72630c85906e1ae1d54340a7e0
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since nix 2.14 the handling of `nix-collect-garbage` changed as a result of
the XDG-handling.

This added option is to mitigate for this change.
---
 nixos/modules/services/misc/nix-gc.nix | 29 ++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
index 97596d28cd89..a47d609d72ef 100644
--- a/nixos/modules/services/misc/nix-gc.nix
+++ b/nixos/modules/services/misc/nix-gc.nix
@@ -71,6 +71,17 @@ in
         '';
       };
 
+      perUser = mkOption {
+        default = false;
+        type = types.bool;
+        description = lib.mdDoc ''
+          Run the garbage collector for each user.
+          This is only useful when using `--delete-old` or `--delete-older-than`.
+
+          This option can not be used with empty `options`.
+        '';
+      };
+
     };
 
   };
@@ -84,6 +95,11 @@ in
         assertion = cfg.automatic -> config.nix.enable;
         message = ''nix.gc.automatic requires nix.enable'';
       }
+
+      {
+        assertion = cfg.perUser -> cfg.options != "";
+        message = ''nix.gc.perUser can not be used with empty nix.gc.options'';
+      }
     ];
 
     systemd.services.nix-gc = lib.mkIf config.nix.enable {
@@ -99,6 +115,19 @@ in
       };
     };
 
+    systemd.user.services.nix-gc = lib.mkIf (config.nix.enable && cfg.perUser) {
+      description = "Nix Garbage Collector";
+      script = "exec ${config.nix.package.out}/bin/nix-collect-garbage ${cfg.options}";
+      startAt = optional cfg.automatic cfg.dates;
+    };
+
+    systemd.user.timers.nix-gc = lib.mkIf (cfg.automatic && cfg.perUser) {
+      timerConfig = {
+        RandomizedDelaySec = cfg.randomizedDelaySec;
+        Persistent = cfg.persistent;
+      };
+    };
+
   };
 
 }
