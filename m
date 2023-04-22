From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <fdschonborn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/tests/budgie: Add budgie-analogue-clock-applet
Date: Sat, 22 Apr 2023 00:48:07 +0000
Message-ID: <227526.patch.45d0a21ce60a@nixpkgs.nixlore.dev>
In-Reply-To: <227526@nixpkgs.nixlore.dev>
References: <227526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227526/commits/45d0a21ce60a3a7b9a80a514b17496bd40d01a96
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <fdschonborn@gmail.com>
---
 nixos/tests/budgie.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/budgie.nix b/nixos/tests/budgie.nix
index b9eba74b450b..a2599572b3bf 100644
--- a/nixos/tests/budgie.nix
+++ b/nixos/tests/budgie.nix
@@ -20,7 +20,12 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
       };
     };
 
-    services.xserver.desktopManager.budgie.enable = true;
+    services.xserver.desktopManager.budgie = {
+      enable = true;
+      extraPlugins = [
+        pkgs.budgie.budgie-analogue-clock-applet
+      ];
+    };
   };
 
   testScript = { nodes, ... }:
