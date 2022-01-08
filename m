From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parallels: update support for Parallels Tools
Date: Sat, 08 Jan 2022 17:01:29 +0000
Message-ID: <153665.rc780686167@nixpkgs.nixlore.dev>
In-Reply-To: <153665.rc780645270@nixpkgs.nixlore.dev>
References: <153665@nixpkgs.nixlore.dev> <153665.rc780645270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665#discussion_r780686167
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/parallels-guest.nix b/nixos/modules/virtualisation/parallels-guest.nix
> @@ -45,34 +47,36 @@ in
> [...]
> +        Option "NoMTRR"
> +      '';
>      };
>  
>      hardware.opengl.package = prl-tools;
>      hardware.opengl.package32 = pkgs.pkgsi686Linux.linuxPackages.prl-tools.override { libsOnly = true; kernel = null; };
> -    hardware.opengl.setLdLibraryPath = true;
> +    hardware.opengl.extraPackages = [ pkgs.mesa.drivers ];

Seems that we should use the [VirGL 3D driver](https://virgil3d.github.io/) provided by Mesa instead.
