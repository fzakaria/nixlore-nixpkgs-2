From: "Patrick Widmer" <patrick.widmer@tbwnet.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfs: declare request-key.conf as text
Date: Fri, 24 Feb 2023 13:08:37 +0000
Message-ID: <218019.patch.a415b767ade9@nixpkgs.nixlore.dev>
In-Reply-To: <218019@nixpkgs.nixlore.dev>
References: <218019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218019/commits/a415b767ade97f9a15f9b0660d2b24649a3cd627
X-GitHub-Login: patwid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this allows to properly merge the request-key.conf with other modules
declaring their own

e.g. this allows the usage of both nfs and cifs with the workaround
documented here:
https://github.com/NixOS/nixpkgs/issues/34638#issuecomment-524688091
---
 nixos/modules/tasks/filesystems/nfs.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/nfs.nix b/nixos/modules/tasks/filesystems/nfs.nix
index 8c631f0772db..b2c89dc3f209 100644
--- a/nixos/modules/tasks/filesystems/nfs.nix
+++ b/nixos/modules/tasks/filesystems/nfs.nix
@@ -14,7 +14,7 @@ let
 
   idmapdConfFile = format.generate "idmapd.conf" cfg.idmapd.settings;
   nfsConfFile = pkgs.writeText "nfs.conf" cfg.extraConfig;
-  requestKeyConfFile = pkgs.writeText "request-key.conf" ''
+  requestKeyConf = ''
     create id_resolver * * ${pkgs.nfs-utils}/bin/nfsidmap -t 600 %k %d
   '';
 
@@ -87,7 +87,7 @@ in
     environment.etc = {
       "idmapd.conf".source = idmapdConfFile;
       "nfs.conf".source = nfsConfFile;
-      "request-key.conf".source = requestKeyConfFile;
+      "request-key.conf".text = requestKeyConf;
     };
 
     systemd.services.nfs-blkmap =
