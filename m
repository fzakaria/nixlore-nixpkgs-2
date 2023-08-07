From: "Pavel Anpin" <pavel@anpin.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirtd: added QEMU hook option
Date: Mon, 07 Aug 2023 07:18:51 +0000
Message-ID: <247679.patch.f38bae46dbe2@nixpkgs.nixlore.dev>
In-Reply-To: <247679@nixpkgs.nixlore.dev>
References: <247679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247679/commits/f38bae46dbe2af5462cc0741e06a6e1fd410e3dd
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pavel Anpin <pavel@anpin.fyi>
Co-authored-by: Viktor Vilhelm Sonesten <v@tmplt.dev>
---
 nixos/modules/virtualisation/libvirtd.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 8dfe04cea542..b0a48e8d576f 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -127,6 +127,14 @@ let
           QEMU's swtpm options.
         '';
       };
+
+      hook = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        description = lib.mdDoc ''
+          QEMU's hook script.
+        '';
+      };
     };
   };
 in
@@ -337,6 +345,17 @@ in
           ln -s --force ${ovmfpackage}/FV/AAVMF_VARS.fd /run/${dirName}/nix-ovmf/
           ln -s --force ${ovmfpackage}/FV/OVMF_VARS.fd /run/${dirName}/nix-ovmf/
         '')}
+
+        ${if cfg.qemu.hook != null then ''
+          # copy qemu hook script
+          mkdir -p /var/lib/libvirt/hooks
+          chmod 755 /var/lib/libvirt/hooks
+          cp -f ${cfg.qemu.hook} /var/lib/libvirt/hooks/qemu
+          chmod +x /var/lib/libvirt/hooks/qemu
+        '' else ''
+          # remove qemu hook script if it is not configured
+          rm -f /var/lib/libvirt/hooks/qemu
+        ''}
       '';
 
       serviceConfig = {
