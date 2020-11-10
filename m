From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tzdata: revert to fat format
Date: Tue, 10 Nov 2020 07:33:13 +0000
Message-ID: <102946.c724520111@nixpkgs.nixlore.dev>
In-Reply-To: <102946@nixpkgs.nixlore.dev>
References: <102946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102946#issuecomment-724520111
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `configuration.nix` workaround for those who don’t want to wait for their entire system to rebuild:
> 
> ```nix
> {
>   environment.etc.zoneinfo.source = lib.mkForce "${
>       pkgs.tzdata.overrideAttrs (old: {
>         makeFlags = old.makeFlags
>           ++ [ ''CFLAGS+=-DZIC_BLOAT_DEFAULT=\"fat\"'' ];
>       })
>     }/share/zoneinfo";
> }
> ```

That fixed it for me, Thanks!
