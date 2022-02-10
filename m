From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages: bump default 5.10 -> 5.15
Date: Thu, 10 Feb 2022 10:02:12 +0000
Message-ID: <158919.rc803499172@nixpkgs.nixlore.dev>
In-Reply-To: <158919.rc803406320@nixpkgs.nixlore.dev>
References: <158919@nixpkgs.nixlore.dev> <158919.rc803406320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158919#discussion_r803499172
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -35,7 +35,7 @@ in
>      };
>  
>      boot.kernelPackages = mkOption {
> -      default = pkgs.linuxPackages;
> +      default = if stdenv.isi686 then pkgs.linuxKernel.packages.linux_5_10 else pkgs.linuxPackages;

I trust that there's only one place where the default kernel branch is defined, so my idea would mean
```diff
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -530,3 +530,3 @@ in {
   packageAliases = {
-    linux_default = packages.linux_5_10;
+    linux_default = if stdenv.hostPlatform.isi686 then packages.linux_5_10 else packages.linux_5_15;
     # Update this when adding the newest kernel major version!
```
