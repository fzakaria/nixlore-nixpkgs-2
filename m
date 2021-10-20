From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Startx improvements
Date: Wed, 20 Oct 2021 03:09:45 +0000
Message-ID: <100774.rc732383330@nixpkgs.nixlore.dev>
In-Reply-To: <100774.patch.d3113a62b872@nixpkgs.nixlore.dev>
References: <100774@nixpkgs.nixlore.dev> <100774.patch.d3113a62b872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100774#discussion_r732383330
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -758,8 +765,8 @@ self: super:
>      ];
>      propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ self.xauth ]
>                           ++ lib.optionals isDarwin [ self.libX11 self.xorgproto ];
> -    prePatch = ''
> -      sed -i 's|^defaultserverargs="|&-logfile \"$HOME/.xorg.log\"|p' startx.cpp
> +    postFixup = ''
> +      substituteInPlace $out/bin/startx --replace $out/etc/X11/xinit/xserverrc /etc/X11/xinit/xserverrc

Hi, was not replacing 
`sysclientrc=/nix/store/mxd6541naki8673njjkq0d153vlwsskv-xinit-1.4.1/etc/X11/xinit/xinitrc`
intentional?
