From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] util-linux: 2.38.1 -> 2.39, add darwin support
Date: Mon, 22 May 2023 01:15:08 +0000
Message-ID: <232713.c1556369780@nixpkgs.nixlore.dev>
In-Reply-To: <232713@nixpkgs.nixlore.dev>
References: <232713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232713#issuecomment-1556369780
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like it fails to build on x86_64-darwin:
> 
> ```shell
> $ nix-build -A util-linux --argstr system x86_64-darwin
> ...
> Undefined symbols for architecture x86_64:
>   "_open_memstream", referenced from:
>       _main in wall-wall.o
> ld: symbol(s) not found for architecture x86_64
> ...
> ```
> 
> Probably this can be fixed with `memstreamHook` or `darwin.apple_sdk_11_0.callPackage`?

Thank you. `memstreamHook` seemed to do the trick.
