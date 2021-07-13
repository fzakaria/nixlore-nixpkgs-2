From: "natto1784" <singh.amneesh1784@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/proxychains: change copyConfig to false
Date: Tue, 13 Jul 2021 07:51:46 +0000
Message-ID: <130075.patch.bc71977baa4f@nixpkgs.nixlore.dev>
In-Reply-To: <130075@nixpkgs.nixlore.dev>
References: <130075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130075/commits/bc71977baa4f1c0180728d13fe89f525b706aaf8
X-GitHub-Login: natto1784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/proxychains.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/proxychains.nix b/nixos/modules/programs/proxychains.nix
index 7743f79c1c0a..5058d673cc3a 100644
--- a/nixos/modules/programs/proxychains.nix
+++ b/nixos/modules/programs/proxychains.nix
@@ -159,7 +159,12 @@ in {
       };
 
     environment.etc."proxychains.conf".text = configFile;
-    environment.systemPackages = [ pkgs.proxychains ];
+    environment.systemPackages =
+      [
+        pkgs.proxychains.override {
+          copyConfig = false;
+        }
+      ];
   };
 
 }
