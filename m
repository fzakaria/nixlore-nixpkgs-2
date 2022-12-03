From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boot.initrd.network.tailscale.enable
Date: Sat, 03 Dec 2022 08:56:38 +0000
Message-ID: <204249.rc1038751822@nixpkgs.nixlore.dev>
In-Reply-To: <204249.patch.352f91554320@nixpkgs.nixlore.dev>
References: <204249@nixpkgs.nixlore.dev> <204249.patch.352f91554320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204249#discussion_r1038751822
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-tailscale.nix b/nixos/modules/system/boot/initrd-tailscale.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +    # Add Tailscale and ip binaries to the initrd
> +    # The shared libraries are required for DNS resolution
> +    boot.initrd.extraUtilsCommands = ''
> +      copy_bin_and_libs ${pkgs.tailscale}/bin/tailscale
> +      copy_bin_and_libs ${pkgs.iproute2}/bin/ip
> +
> +      cp -pv ${pkgs.glibc}/lib/libresolv.so.2 $out/lib

TODO: What are the min dependencies required by tailscale? Are these needed. Is Ip needed. etc.
