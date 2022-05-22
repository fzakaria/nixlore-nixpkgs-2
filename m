From: "Norbert Melzer" <timmelzer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kvdo: mark kernel module as broken for other kernels than 5.15
Date: Sun, 22 May 2022 08:31:56 +0000
Message-ID: <173957.patch.078d2ba44e70@nixpkgs.nixlore.dev>
In-Reply-To: <173957@nixpkgs.nixlore.dev>
References: <173957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173957/commits/078d2ba44e70440f573f0dee38d7efea1070d3e9
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kvdo/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kvdo/default.nix b/pkgs/os-specific/linux/kvdo/default.nix
index 74895e11bd5a..ac997108bfd4 100644
--- a/pkgs/os-specific/linux/kvdo/default.nix
+++ b/pkgs/os-specific/linux/kvdo/default.nix
@@ -27,5 +27,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/dm-vdo/kvdo";
     description = "A pair of kernel modules which provide pools of deduplicated and/or compressed block storage";
     platforms = platforms.linux;
+    # The module currently does not compile with any other kernel than the 5.15 series.
+    broken = !(lib.hasPrefix "5.15." kernel.version);
   };
 }
