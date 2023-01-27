From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cri-o: add aufs, devmapper, and zfs to storageDrivers
Date: Fri, 27 Jan 2023 23:04:06 +0000
Message-ID: <213036.rc1089531274@nixpkgs.nixlore.dev>
In-Reply-To: <213036.rc1089497941@nixpkgs.nixlore.dev>
References: <213036@nixpkgs.nixlore.dev> <213036.rc1089497941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213036#discussion_r1089531274
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/cri-o.nix b/nixos/modules/virtualisation/cri-o.nix
> @@ -126,7 +126,7 @@ in
>        documentation = [ "https://github.com/cri-o/cri-o" ];
>        wantedBy = [ "multi-user.target" ];
>        after = [ "network.target" ];
> -      path = [ cfg.package ];
> +      path = [ cfg.package ] ++ optional (cfg.storageDriver == "zfs") config.boot.zfs.package;

Sorry, I meant for it to be moved `crioPackage` as well.

```diff
--- a/nixos/modules/virtualisation/cri-o.nix
+++ b/nixos/modules/virtualisation/cri-o.nix
@@ -4,7 +4,10 @@ with lib;
 let
   cfg = config.virtualisation.cri-o;
 
-  crioPackage = (pkgs.cri-o.override { inherit (cfg) extraPackages; });
+  crioPackage = (pkgs.cri-o.override {
+    extraPackages = cfg.extraPackages
+      ++ lib.optional (builtins.elem "zfs" config.boot.supportedFilesystems) config.boot.zfs.package;
+  });
 
 in
 {
@@ -20,7 +23,7 @@ in
     enable = mkEnableOption "Container Runtime Interface for OCI (CRI-O)";
 
     storageDriver = mkOption {
-      type = types.enum [ "btrfs" "overlay" "vfs" ];
+      type = types.enum [ "aufs" "btrfs" "devmapper" "overlay" "vfs" "zfs" ];
       default = "overlay";
       description = "Storage driver to be used";
     };

```
