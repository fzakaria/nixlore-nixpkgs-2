From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: add MinGW-w64 support
Date: Wed, 11 Nov 2020 22:46:40 +0000
Message-ID: <103358.rc521683808@nixpkgs.nixlore.dev>
In-Reply-To: <103358.rc521299093@nixpkgs.nixlore.dev>
References: <103358@nixpkgs.nixlore.dev> <103358.rc521299093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103358#discussion_r521683808
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/packages.nix b/pkgs/misc/emulators/wine/packages.nix
> @@ -10,13 +10,15 @@ in with src; {
>      inherit src version supportFlags;
>      pkgArches = [ pkgsi686Linux ];
>      geckos = [ gecko32 ];
> +    mingwW64Gccs = with pkgsCross; [ mingw32.buildPackages.gcc ];

The naming of the `pkgsCross` MinGW-w64 packages is weird and inconsistent. `pkgsCross.mingw32` is actually the 32bit build target of MinGW-w64 and not the old MinGW project which MinGW-w64 was forked from.

The name has to be the same for all builds, so I think it's better to stick to the name of the actual project.
