From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] nixos/containers: assert that grub should not be enabled
Date: Sun, 01 May 2022 15:25:53 +0000
Message-ID: <171149.patch.1616a51b7ada@nixpkgs.nixlore.dev>
In-Reply-To: <171149@nixpkgs.nixlore.dev>
References: <171149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171149/commits/1616a51b7ada4009b95dcf896fb6ac9163b6567c
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/nixos-containers.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 23228a109bce..f4fcaa9d3036 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -877,5 +877,14 @@ in
       "tap"
       "tun"
     ];
+
+    assertions = [
+      {
+        assertion = !(config.boot.isContainer && config.boot.loader.grub.enable);
+        message = ''
+          GRUB should not be used in a container.
+        '';
+      }
+    ];
   });
 }
