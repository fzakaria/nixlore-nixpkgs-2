From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce `types.raw`
Date: Thu, 17 Feb 2022 18:47:42 +0000
Message-ID: <160489.rc809362902@nixpkgs.nixlore.dev>
In-Reply-To: <160489.rc809330457@nixpkgs.nixlore.dev>
References: <160489@nixpkgs.nixlore.dev> <160489.rc809330457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160489#discussion_r809362902
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -138,7 +138,7 @@ rec {
>              # support for that, in turn it's lazy in its values. This means e.g.
>              # a `_module.args.pkgs = import (fetchTarball { ... }) {}` won't
>              # start a download when `pkgs` wasn't evaluated.
> -            type = types.lazyAttrsOf types.unspecified;
> +            type = types.lazyAttrsOf types.raw;

See https://github.com/NixOS/nixpkgs/pull/160489#issuecomment-1043295380, `mkForce` and co. still work on the spine
