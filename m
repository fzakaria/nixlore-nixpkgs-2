From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: make `either` expose submodules
Date: Wed, 04 Jan 2023 17:19:19 +0000
Message-ID: <208227.rc1061713211@nixpkgs.nixlore.dev>
In-Reply-To: <208227.patch.f15728151ff2@nixpkgs.nixlore.dev>
References: <208227@nixpkgs.nixlore.dev> <208227.patch.f15728151ff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208227#discussion_r1061713211
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -869,9 +869,17 @@ rec {
>    # option declarations in submodules have accurate position information.
>    # TODO: Merge this into mergeOptionDecls
>    fixupOptionType = loc: opt:
> -    if opt.type.getSubModules or null == null
> +    builtins.addErrorContext ''
> +      while evaluating the type of option `${showOption loc}`

I don't think this is the right location for this, the type isn't actually evaluated here. Instead I'd put it near the `warnDeprecation` trigger, or maybe even in `mergeDefinitions` (maybe `warnDeprecation` should even be there too)
