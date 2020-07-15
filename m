From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/slock: make the package configurable
Date: Wed, 15 Jul 2020 05:56:01 +0000
Message-ID: <93163.patch.da2af3369639@nixpkgs.nixlore.dev>
In-Reply-To: <93163@nixpkgs.nixlore.dev>
References: <93163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93163/commits/da2af3369639896fdb85cdb81540759c74a8b7d3
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/slock.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/slock.nix b/nixos/modules/programs/slock.nix
index 0e1281e62cd7..07c0925fd726 100644
--- a/nixos/modules/programs/slock.nix
+++ b/nixos/modules/programs/slock.nix
@@ -16,11 +16,19 @@ in
           Whether to install slock screen locker with setuid wrapper.
         '';
       };
+      package = mkOption {
+        type = types.package;
+        default = pkgs.slock;
+        defaultText = "pkgs.slock";
+        description = ''
+          slock package to use.
+        '';
+      };
     };
   };
 
   config = mkIf cfg.enable {
-    environment.systemPackages = [ pkgs.slock ];
-    security.wrappers.slock.source = "${pkgs.slock.out}/bin/slock";
+    environment.systemPackages = [ cfg.package ];
+    security.wrappers.slock.source = "${cfg.package}/bin/slock";
   };
 }
