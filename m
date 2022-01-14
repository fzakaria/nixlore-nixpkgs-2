From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos/tests/lvm2: don't try to add script from vdo to initrd
Date: Fri, 14 Jan 2022 04:26:57 +0000
Message-ID: <154981.patch.6a8face381e3@nixpkgs.nixlore.dev>
In-Reply-To: <154981@nixpkgs.nixlore.dev>
References: <154981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154981/commits/6a8face381e3424aaa733ad183e5dc6a9fab7f98
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/lvm.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/lvm.nix b/nixos/modules/tasks/lvm.nix
index 3d48ba492c47..59711f90dce3 100644
--- a/nixos/modules/tasks/lvm.nix
+++ b/nixos/modules/tasks/lvm.nix
@@ -72,13 +72,13 @@ in {
           kernelModules = [ "kvdo" ];
 
           extraUtilsCommands = ''
-            for BIN in ${pkgs.vdo}/bin/*; do
-              copy_bin_and_libs $BIN
+            ls ${pkgs.vdo}/bin/ | grep -v adaptLVMVDO | while read BIN; do
+              copy_bin_and_libs ${pkgs.vdo}/bin/$BIN
             done
           '';
 
           extraUtilsCommandsTest = ''
-            ls ${pkgs.vdo}/bin/ | while read BIN; do
+            ls ${pkgs.vdo}/bin/ | grep -v adaptLVMVDO | while read BIN; do
               $out/bin/$(basename $BIN) --help > /dev/null
             done
           '';
