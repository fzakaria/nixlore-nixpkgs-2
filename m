From: =?utf-8?q?Tristan_Dani=C3=ABl_Maat?= <tm@tlater.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages_latest.nvidia-x11: Fix build on 5.13 kernels
Date: Sat, 07 Aug 2021 16:56:58 +0000
Message-ID: <133031.patch.9b7cd50227cd@nixpkgs.nixlore.dev>
In-Reply-To: <133031@nixpkgs.nixlore.dev>
References: <133031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133031/commits/9b7cd50227cd46349b446e014db5813ae43bdcc8
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #132840.
---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 92f6bd906250..0d38bf503b63 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -23,6 +23,20 @@ rec {
       sha256_64bit = "120ymf59l6nipczszf82lrm2p4ihhqyv2pfwwfg9wy96vqcckc8i";
       settingsSha256 = "08jh7g34p9yxv5fh1cw0r2pjx65ryiv3w2lk1qg0gxn2r7xypkx0";
       persistencedSha256 = "040gx4wqp3hxcfb4aba4sl7b01ixr5slhzw0xldwcqlmhpwqphi5";
+
+      patches = [
+        # Patch to allow building on 5.13+ kernels
+        (fetchurl {
+          url = "https://gist.githubusercontent.com/joanbm/4a9d392e6f2d45c93ef434bda78174e5/raw/60a9d3846e6ba377da8cecaf56dd8eefa35ce03d/nvidia-fix-linux-5.13.patch";
+          sha256 = "bwIZmZlkp02X5SorccTtjNkWpRks61QtvvybNd+0Oqo=";
+
+          # We put the source in kernel/ before patchPhase, so we need to fix the paths.
+          postFetch = ''
+            sed -i 's|--- a/|--- a/kernel/|' $out
+            sed -i 's|--- b/|--- b/kernel/|' $out
+          '';
+        })
+      ];
     }
     else legacy_390;
 
