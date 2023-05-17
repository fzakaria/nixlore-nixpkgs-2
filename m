From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix evaluation of i686-linux
Date: Wed, 17 May 2023 13:56:23 +0000
Message-ID: <232259.c1551446569@nixpkgs.nixlore.dev>
In-Reply-To: <232259@nixpkgs.nixlore.dev>
References: <232259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232259#issuecomment-1551446569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks evaluation in nix-index-database... [Mic92/nix-index-database#56](https://github.com/Mic92/nix-index-database/issues/56) Where is gtkSupport defined?
> 
> ```
> error: anonymous function at /home/joerg/git/nixpkgs/pkgs/development/compilers/openjdk/bootstrap.nix:1:1 called with unexpected argument 'gtkSupport'
> 
>        at /home/joerg/git/nixpkgs/lib/customisation.nix:80:16:
> 
>            79|     let
>            80|       result = f origArgs;
>              |                ^
>            81|
> (use '--show-trace' to show detailed location information)
> 
> noglob nix shell --inputs-from .# nixpkgs#nix-index -c nix-index --db    2>&1  12.91s user 2.64s system 73% cpu 21.142 total
> ```



https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix#L19
