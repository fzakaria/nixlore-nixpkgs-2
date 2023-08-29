From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta.mainProgram missing
Date: Tue, 29 Aug 2023 00:11:00 +0000
Message-ID: <219567.c1696588700@nixpkgs.nixlore.dev>
In-Reply-To: <219567@nixpkgs.nixlore.dev>
References: <219567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219567#issuecomment-1696588700
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overlay to remove the warning while the generating script is not changed:
> 
> ```nix
> _: pkgs:
> {
>   xorg = pkgs.xorg // {
>     xrandr = pkgs.xorg.xrandr.overrideAttrs (_: prev: {
>       meta = prev.meta // {
>         mainProgram = "xrandr";
>       };
>     });
>   };
> }
> ```

Can be fixed here https://github.com/NixOS/nixpkgs/blob/06b25e93b9c55eab215b3e4d76b34f7edb3c5dac/pkgs/servers/x11/xorg/overrides.nix#L978
