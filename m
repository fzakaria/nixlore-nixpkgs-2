From: =?utf-8?q?Bla=C5=BE_Hrastnik?= <blaz@mxxn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] stage-1: Set zstd -10 as the default compressor if kernel is newer than 5.9
Date: Thu, 03 Dec 2020 09:35:58 +0000
Message-ID: <105777.patch.82c9753e81cb@nixpkgs.nixlore.dev>
In-Reply-To: <105777@nixpkgs.nixlore.dev>
References: <105777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105777/commits/82c9753e81cbca5f530a1e8d36aaa8a368379eb5
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 0f5787a19210..db64b9d1beff 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -512,7 +512,12 @@ in
 
     boot.initrd.compressor = mkOption {
       internal = true;
-      default = "gzip -9n";
+      default = (
+        if lib.versionAtLeast config.boot.kernelPackages.kernel.version "5.9" then
+          "${lib.getBin pkgs.zstd}/bin/zstd -10"
+        else
+          "gzip -9n"
+        );
       type = types.str;
       description = "The compressor to use on the initrd image.";
       example = "xz";
