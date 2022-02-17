From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce `types.raw`
Date: Thu, 17 Feb 2022 18:07:30 +0000
Message-ID: <160489.rc809330457@nixpkgs.nixlore.dev>
In-Reply-To: <160489.patch.ff13cd5d3e39@nixpkgs.nixlore.dev>
References: <160489@nixpkgs.nixlore.dev> <160489.patch.ff13cd5d3e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160489#discussion_r809330457
X-GitHub-Login: roberth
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

I don't think this is the right trade-off. It's already lazy and when you do access an attr value, like that of `pkgs`, you'll force it anyway. Checking its `type` attr before returning it is a cheap and one-time operation.
