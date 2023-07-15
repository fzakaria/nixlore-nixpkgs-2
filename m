From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xorg.*: update to latest version
Date: Sat, 15 Jul 2023 17:35:28 +0000
Message-ID: <241220.rc1264507698@nixpkgs.nixlore.dev>
In-Reply-To: <241220.patch.1d35186f4098@nixpkgs.nixlore.dev>
References: <241220@nixpkgs.nixlore.dev> <241220.patch.1d35186f4098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241220#discussion_r1264507698
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -419,7 +419,11 @@ self: super:
> [...]
>    });
>  
> -  xf86inputkeyboard = brokenOnDarwin super.xf86inputkeyboard; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86inputkeyboard.x86_64-darwin
> +  xf86inputkeyboard = super.xf86inputkeyboard.overrideAttrs (attrs: {
> +    meta = attrs.meta // {
> +      platforms = lib.platforms.freebsd ++ lib.platforms.netbsd ++ lib.platforms.openbsd;
> +    };
> +  });

Why did you drop it from `*-linux`?
