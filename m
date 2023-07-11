From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use lib.optional instead of 'then []'
Date: Tue, 11 Jul 2023 13:30:11 +0000
Message-ID: <237083.rc1259742384@nixpkgs.nixlore.dev>
In-Reply-To: <237083.rc1259381989@nixpkgs.nixlore.dev>
References: <237083@nixpkgs.nixlore.dev> <237083.rc1259381989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237083#discussion_r1259742384
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -39,9 +39,7 @@ with lib;
>  
>      # !!! Hack - attributes expected by other modules.
>      environment.systemPackages = [ pkgs.grub2_efi ]
> -      ++ (if pkgs.stdenv.hostPlatform.system == "aarch64-linux"
> -          then []
> -          else [ pkgs.grub2 pkgs.syslinux ]);
> +      ++ (lib.optional (pkgs.stdenv.hostPlatform.system != "aarch64-linux") pkgs.grub2 pkgs.syslinux);

`(lib.optionals (pkgs.stdenv.hostPlatform.system != "aarch64-linux") [pkgs.grub2 pkgs.syslinux])`
