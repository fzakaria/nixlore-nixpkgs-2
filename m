From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbsd: Remove some env vars that are probably not needed.
Date: Fri, 23 Apr 2021 22:51:32 +0000
Message-ID: <120283.rc619531455@nixpkgs.nixlore.dev>
In-Reply-To: <120283.rc619519893@nixpkgs.nixlore.dev>
References: <120283@nixpkgs.nixlore.dev> <120283.rc619519893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120283#discussion_r619531455
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -94,6 +86,9 @@ in lib.makeScopeWithSplicing
>        platforms = platforms.unix;
>        license = licenses.bsd2;
>      };
> +  } // lib.optionalAttrs stdenv'.hasCC {
> +    # TODO should CC wrapper set this?
> +    CPP = "${stdenv'.cc.targetPrefix}cpp";

@alyssais That's most of my TODOs, I'm sort of OK with that.

I think the issue is that clang didn't install a separate `cpp`, and lots of stuff does `gcc -E`/`clang -E`. I'm recalling when setting `LD` everywhere broke a bunch of things too.

Also, the wrapper might need to be adapted to assume the `-E` flag.
