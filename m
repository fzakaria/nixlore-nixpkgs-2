From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netboot: use initialRamdisk and prepend the nix store squashfs
Date: Mon, 01 May 2023 10:00:25 +0000
Message-ID: <228810.rc1181493520@nixpkgs.nixlore.dev>
In-Reply-To: <228810.patch.0450560eb273@nixpkgs.nixlore.dev>
References: <228810@nixpkgs.nixlore.dev> <228810.patch.0450560eb273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228810#discussion_r1181493520
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -72,32 +76,33 @@ with lib;
> [...]
>  
>      system.build.netbootIpxeScript = pkgs.writeTextDir "netboot.ipxe" ''
>        #!ipxe
>        # Use the cmdline variable to allow the user to specify custom kernel params
>        # when chainloading this script from other iPXE scripts like netboot.xyz
> -      kernel ${pkgs.stdenv.hostPlatform.linux-kernel.target} init=${config.system.build.toplevel}/init initrd=initrd ${toString config.boot.kernelParams} ''${cmdline}
> -      initrd initrd
> +      kernel ${pkgs.stdenv.hostPlatform.linux-kernel.target} init=${config.system.build.toplevel}/init initrd=${config.system.build.initialRamdisk}/${config.system.boot.loader.initrdFile} ${toString config.boot.kernelParams} ''${cmdline}

Is this right? The kernel wouldn't know about the store path for the initrd, right?

Did you mean this?

```suggestion
      kernel ${pkgs.stdenv.hostPlatform.linux-kernel.target} init=${config.system.build.toplevel}/init initrd=${config.system.boot.loader.initrdFile} ${toString config.boot.kernelParams} ''${cmdline}
```
