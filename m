From: "George-Cristian Jiglau" <george@mux.ro>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libvirtd: extraConfig goes first
Date: Tue, 13 Apr 2021 17:36:47 +0000
Message-ID: <119353.patch.9df0cd5085a3@nixpkgs.nixlore.dev>
In-Reply-To: <119353@nixpkgs.nixlore.dev>
References: <119353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119353/commits/9df0cd5085a3ded3cc18126522af9ea4f9dc6758
X-GitHub-Login: noonien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case of duplicate config names, libvirtd only uses the first value found.
This prevents users from defining auth_unix_ro and auth_unix_rw configs in
extraConfig. The commit fixes this issue by putting extraConfig first.
---
 nixos/modules/virtualisation/libvirtd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index f43c44f5dcab..632773d1e981 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -7,9 +7,9 @@ let
   cfg = config.virtualisation.libvirtd;
   vswitch = config.virtualisation.vswitch;
   configFile = pkgs.writeText "libvirtd.conf" ''
+    ${cfg.extraConfig}
     auth_unix_ro = "polkit"
     auth_unix_rw = "polkit"
-    ${cfg.extraConfig}
   '';
   qemuConfigFile = pkgs.writeText "qemu.conf" ''
     ${optionalString cfg.qemuOvmf ''
