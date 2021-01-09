From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] co-log, chronos: unmarkBroken by disabling tests for chronos
Date: Sat, 09 Jan 2021 02:18:28 +0000
Message-ID: <108780.rc554276861@nixpkgs.nixlore.dev>
In-Reply-To: <108780.patch.39476955ed9f@nixpkgs.nixlore.dev>
References: <108780@nixpkgs.nixlore.dev> <108780.patch.39476955ed9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108780#discussion_r554276861
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -928,6 +928,14 @@ self: super: {
> [...]
>  
> +  # https://github.com/andrewthad/chronos/issues/62
> +  # doctests are failing on newer GHC versions
> +  chronos = unmarkBroken (dontCheck super.chronos);
> +
> +  # The chronos dependency is what's causing this to fail, due to the above
> +  # issue with doctests
> +  co-log = unmarkBroken super.co-log;

Instead of marking these unbroken here, can you just remove them from the `broken-packages` list in `configuration-hackage2nix.yaml`?

Here is a PR doing something similar: https://github.com/NixOS/nixpkgs/pull/108788/files#diff-3139f03f40f0c7740a4003f88522ac0af603af77f746f3e6bb8e26cccc1eaf88L8334

This this, you can remove the `co-log = ` line, and just keep the `chronos = dontCheck super.chronos;` line.

Also, thanks for linking to the upstream issue for `chronos`!
