From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg.xinit: also use systemwide xinitrc
Date: Mon, 28 Nov 2022 00:06:15 +0000
Message-ID: <186997.rc1033035752@nixpkgs.nixlore.dev>
In-Reply-To: <186997.patch.d9b9d697e25c@nixpkgs.nixlore.dev>
References: <186997@nixpkgs.nixlore.dev> <186997.patch.d9b9d697e25c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186997#discussion_r1033035752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -978,7 +978,8 @@ self: super:
>      propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ self.xauth ]
>                           ++ lib.optionals isDarwin [ self.libX11 self.xorgproto ];
>      postFixup = ''
> -      substituteInPlace $out/bin/startx --replace $out/etc/X11/xinit/xserverrc /etc/X11/xinit/xserverrc
> +      substituteInPlace $out/bin/startx --replace $out/etc/X11/xinit/xserverrc /etc/X11/xinit/xserverrc \
> +                                        --replace $out/etc/X11/xinit/xinitrc /etc/X11/xinit/xinitrc

```suggestion
      substituteInPlace $out/bin/startx \
        --replace $out/etc/X11/xinit/xserverrc /etc/X11/xinit/xserverrc \
        --replace $out/etc/X11/xinit/xinitrc /etc/X11/xinit/xinitrc
```
