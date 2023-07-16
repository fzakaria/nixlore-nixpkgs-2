From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xorg.*: update to latest version
Date: Sun, 16 Jul 2023 02:42:31 +0000
Message-ID: <241220.rc1264596850@nixpkgs.nixlore.dev>
In-Reply-To: <241220.rc1264507698@nixpkgs.nixlore.dev>
References: <241220@nixpkgs.nixlore.dev> <241220.rc1264507698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241220#discussion_r1264596850
X-GitHub-Login: NickCao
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

Ref: https://gitlab.freedesktop.org/xorg/driver/xf86-input-keyboard/-/blob/master/configure.ac#L61
