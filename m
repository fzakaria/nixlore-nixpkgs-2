From: "MisterPeModder" <MisterPeModder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipwright: 7.0.2 -> 7.1.1
Date: Mon, 02 Oct 2023 23:15:39 +0000
Message-ID: <258470.c1743902989@nixpkgs.nixlore.dev>
In-Reply-To: <258470@nixpkgs.nixlore.dev>
References: <258470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258470#issuecomment-1743902989
X-GitHub-Login: MisterPeModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> when running `nixpkgs-rewview pr 258470`
> 
> ```
> error: builder for '/nix/store/bcqhn5kgngj6mm0ryrq936h515p2hdxd-oot-debug.z64.drv' failed with exit code 1;
>        last 10 log lines:
>        > The supported variants are:
>        >  - debug: Ocarina of Time Debug PAL GC (not Master Quest)
>        >  - pal-gc: Ocarina of Time PAL GameCube (may lead to crashes and instability)
>        >
>        > This is optional if you have imported an Ocarina of Time Master Quest ROM.
>        > If so, please set oot.enable to false and ootMq.enable to true.
>        > If both are enabled, Ship of Harkinian will be built with both ROMs.
>        >
>        > ***
>        >
>        For full logs, run 'nix log /nix/store/bcqhn5kgngj6mm0ryrq936h515p2hdxd-oot-debug.z64.drv'.
> error: 1 dependencies of derivation '/nix/store/09ra8lmbqhza0px9sfjvbbb90yqj5j1r-shipwright-7.1.1.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/5s5ksxaighscndnmchnd2p34zc1x0df9-review-shell.drv' failed to build
> 
> Link to currently reviewing PR:
> https://github.com/NixOS/nixpkgs/pull/258470
> 
> 1 package failed to build:
> shipwright
> ```
> 
> This does seem to be on purpose thou

The way this package is currently setup requires manual setup unfortunately.
Running `nix-store --add-fixed sha1 oot-debug.z64` did the trick for me, the file had to be called exactly `oot-debug.z64` tough. (sha1 cee6bc3c2a634b41728f2af8da54d9bf8cc14099).
