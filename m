From: "Sivizius" <sivizius@sivizius.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/qemu-vm: boot.tmpOnTempfsSize deprecation
Date: Fri, 05 Aug 2022 09:59:13 +0000
Message-ID: <185218.patch.942d2aec3275@nixpkgs.nixlore.dev>
In-Reply-To: <185218@nixpkgs.nixlore.dev>
References: <185218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185218/commits/942d2aec3275897a120553aee6861657230f86ba
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 5b2d81eeb68f..a02e931aa0ac 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -943,6 +943,9 @@ in
             [ "trans=virtio" "version=9p2000.L"  "msize=${toString cfg.msize}" ]
             ++ lib.optional (tag == "nix-store") "cache=loose";
         };
+      legacy = builtins.isBool config.tmpOnTmpfs;
+      tmpOnTmpfs = if legacy then config.tmpOnTmpfs else config.tmpOnTmpfs.enable;
+      tmpOnTmpfsSize = if legacy then config.tmpOnTmpfsSize else config.tmpOnTmpfs.size;
     in
       mkVMOverride (cfg.fileSystems //
       optionalAttrs cfg.useDefaultFilesystems {
@@ -950,13 +953,13 @@ in
         "/".fsType = "ext4";
         "/".autoFormat = true;
       } //
-      optionalAttrs config.boot.tmpOnTmpfs {
+      optionalAttrs tmpOnTmpfs {
         "/tmp" = {
           device = "tmpfs";
           fsType = "tmpfs";
           neededForBoot = true;
           # Sync with systemd's tmp.mount;
-          options = [ "mode=1777" "strictatime" "nosuid" "nodev" "size=${toString config.boot.tmpOnTmpfsSize}" ];
+          options = [ "mode=1777" "strictatime" "nosuid" "nodev" "size=${toString tmpOnTmpfsSize}" ];
         };
       } //
       optionalAttrs cfg.useNixStoreImage {
