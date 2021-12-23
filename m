From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboot: Support cmdline variable from netboot.xyz
Date: Thu, 23 Dec 2021 07:58:02 +0000
Message-ID: <150360.rc774385615@nixpkgs.nixlore.dev>
In-Reply-To: <150360.rc774378061@nixpkgs.nixlore.dev>
References: <150360@nixpkgs.nixlore.dev> <150360.rc774378061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150360#discussion_r774385615
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -94,7 +94,7 @@ with lib;
>  
>      system.build.netbootIpxeScript = pkgs.writeTextDir "netboot.ipxe" ''
>        #!ipxe
> -      kernel ${pkgs.stdenv.hostPlatform.linux-kernel.target} init=${config.system.build.toplevel}/init initrd=initrd ${toString config.boot.kernelParams}
> +      kernel ${pkgs.stdenv.hostPlatform.linux-kernel.target} init=${config.system.build.toplevel}/init initrd=initrd ${toString config.boot.kernelParams} ''${cmdline}

Updated :+1: 

Although I'm not sure if I should default `cmdline` to `config.boot.kernelParams` if `cmdline` is not set, or if it should remain as it is now.
