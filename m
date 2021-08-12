From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/graphics: replace name with pname&version
Date: Thu, 12 Aug 2021 22:50:27 +0000
Message-ID: <133649.rc688134459@nixpkgs.nixlore.dev>
In-Reply-To: <133649.rc688120981@nixpkgs.nixlore.dev>
References: <133649@nixpkgs.nixlore.dev> <133649.rc688120981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133649#discussion_r688134459
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/escrotum/default.nix b/pkgs/tools/graphics/escrotum/default.nix
> @@ -2,7 +2,8 @@
>  }:
>  
>  with python2Packages; buildPythonApplication {
> -  name = "escrotum-2019-06-10";
> +  pname = "escrotum";
> +  version = "unstable-2019-06-10";

If that didn’t change, Nix does not know about `pname`/`version`—it only knows `name`.

If you look at mkDerivation, the `meta.name` is always set from either `name` or `${pname}-${version}`: https://github.com/NixOS/nixpkgs/blob/0a1dca4bf2cb2ca77830f6bddcc790cae7d314e7/pkgs/stdenv/generic/make-derivation.nix#L340

The top-level `name` is set similarly from `name` or `pname`-`version`: https://github.com/NixOS/nixpkgs/blob/3e49dac3e4d8b9f7f9cf887e73c31e56062b8333/pkgs/stdenv/generic/make-derivation.nix#L202-L223

So for Nix it does not matter whether you put “unstable” in pname or version—they’ll get concatenated and parsed anyway.

For package search, it’ll be a breaking change either way. The good news is that the `nix-env -iA` command does not use name at all—it’s an attribute name in `all-packages.nix` and that does not change.
