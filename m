From: "Sivizius" <sivizius@sivizius.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/qemu-vm: Fixed option
Date: Fri, 05 Aug 2022 09:59:14 +0000
Message-ID: <185218.patch.a1532af5db5e@nixpkgs.nixlore.dev>
In-Reply-To: <185218@nixpkgs.nixlore.dev>
References: <185218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185218/commits/a1532af5db5eb9da87d945a5ef6eefe170c43628
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

config.tmpOnTmpfs -> config.boot.tmpOnTmpfs
---
 nixos/modules/virtualisation/qemu-vm.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index a02e931aa0ac..4b867488780b 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -943,9 +943,9 @@ in
             [ "trans=virtio" "version=9p2000.L"  "msize=${toString cfg.msize}" ]
             ++ lib.optional (tag == "nix-store") "cache=loose";
         };
-      legacy = builtins.isBool config.tmpOnTmpfs;
-      tmpOnTmpfs = if legacy then config.tmpOnTmpfs else config.tmpOnTmpfs.enable;
-      tmpOnTmpfsSize = if legacy then config.tmpOnTmpfsSize else config.tmpOnTmpfs.size;
+      legacy = builtins.isBool config.boot.tmpOnTmpfs;
+      tmpOnTmpfs = if legacy then config.boot.tmpOnTmpfs else config.boot.tmpOnTmpfs.enable;
+      tmpOnTmpfsSize = if legacy then config.boot.tmpOnTmpfsSize else config.boot.tmpOnTmpfs.size;
     in
       mkVMOverride (cfg.fileSystems //
       optionalAttrs cfg.useDefaultFilesystems {
