From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbsd: Remove some env vars that are probably not needed.
Date: Fri, 23 Apr 2021 22:11:12 +0000
Message-ID: <120283.rc619519893@nixpkgs.nixlore.dev>
In-Reply-To: <120283.patch.b867117b86d5@nixpkgs.nixlore.dev>
References: <120283@nixpkgs.nixlore.dev> <120283.patch.b867117b86d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120283#discussion_r619519893
X-GitHub-Login: alyssais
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

I'm worried that if we commit this we'll just forget about it and the TODO will be there forever.  How hard would it be to answer this question?
