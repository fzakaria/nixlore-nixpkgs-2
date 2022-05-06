From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coccinelle: 1.1.0 -> 1.1.1
Date: Fri, 06 May 2022 13:38:01 +0000
Message-ID: <171019.rc866838117@nixpkgs.nixlore.dev>
In-Reply-To: <171019.rc862375191@nixpkgs.nixlore.dev>
References: <171019@nixpkgs.nixlore.dev> <171019.rc862375191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171019#discussion_r866838117
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coccinelle/default.nix b/pkgs/development/tools/misc/coccinelle/default.nix
> @@ -1,21 +1,41 @@
> [...]
> +    findlib
> +    menhir
> +    ocaml_pcre
> +    parmap
> +    stdcompat
> +    python3
> +    ncurses
> +    pkg-config

I would expect pcre to not be a direct dependency but rather a transitive dependency via `ocaml_pcre`.

And as you note AUR packages are not usually a good source for dependencies for projects in languages that have their own package managers, since they are usually built unsandboxed and tend to fetch whatever.
