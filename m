From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Tue, 14 Nov 2023 13:58:59 +0000
Message-ID: <260241.rc1392622932@nixpkgs.nixlore.dev>
In-Reply-To: <260241.rc1373702572@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev> <260241.rc1373702572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#discussion_r1392622932
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -228,9 +228,14 @@ let
>  
>    regInfo = hostPkgs.closureInfo { rootPaths = config.virtualisation.additionalPaths; };
>  
> +  # Optionally configure an XBOOTLDR partition if the corresponding mount point is set.
> +  setupXbootldr = config.boot ? loader && config.boot.loader.systemd-boot.xbootldrMountPoint != null;

Here's what happens without the explicit check:
```bash
λ NIX_PATH=nixpkgs=$(pwd) nix-build --option restrict-eval true nixos/release.nix -A manual.x86_64-linux
error:
       … while calling the 'deepSeq' builtin

         at /home/sdh/Downloads/installations/nixpkgs/lib/customisation.nix:286:7:

          285|     in if drv == null then null else
          286|       lib.deepSeq drv' drv';
             |       ^
          287|

       … while evaluating the attribute 'outPath'

         at /home/sdh/Downloads/installations/nixpkgs/lib/customisation.nix:275:13:

          274|           value = commonAttrs // {
          275|             outPath = output.outPath;
             |             ^
          276|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'loader' missing

       at /home/sdh/Downloads/installations/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix:265:19:

          264|   # Optionally configure an XBOOTLDR partition if the corresponding mount point is set.
          265|   setupXbootldr = config.boot.loader.systemd-boot.xbootldrMountPoint != null;
             |                   ^
          266|
```
