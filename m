From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos/cinnamon: init
Date: Sat, 05 Sep 2020 19:41:56 +0000
Message-ID: <97256.rc483981557@nixpkgs.nixlore.dev>
In-Reply-To: <97256.patch.04ea3a0ff68d@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev> <97256.patch.04ea3a0ff68d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256#discussion_r483981557
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
> @@ -0,0 +1,155 @@
> [...]
> +
> +    fonts.fonts = with pkgs; [
> +      cantarell-fonts
> +      dejavu_fonts
> +      source-code-pro # Default monospace font in 3.32
> +      source-sans-pro
> +    ];
> +

you should be able to replace these both with
```
 services.xserver.displayManager.sessionPackages = [ 
  cinnamon.cinnamon-common
];
```

however, the xsession files aren't patched properly
```
[Desktop Entry]
Name=Cinnamon
Comment=This session logs you into Cinnamon
Exec=cinnamon-session-cinnamon
TryExec=/usr/bin/cinnamon
Icon=
Type=Application
```

The stream of execution requires patching like
1. the xsession files to`$out/bin`
2. $out/bin/cinnamon-session-cinnamon and $out/bin/cinnamon-session-cinnamon2d 
```
# these scripts need to be hardcoded to ${cinnamon-session}/bin/cinnamon-session
exec cinnamon-session --session cinnamon "$@"
```
