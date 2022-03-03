From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Thu, 03 Mar 2022 15:59:08 +0000
Message-ID: <162374.rc818802472@nixpkgs.nixlore.dev>
In-Reply-To: <162374.patch.87e418c6b31f@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev> <162374.patch.87e418c6b31f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374#discussion_r818802472
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -55,7 +55,7 @@ in
>  , changelog ? null
>  , mainProgram ? null
>  , doCoverage ? false
> -, doHaddock ? !(ghc.isHaLVM or false)
> +, doHaddock ? !(ghc.isHaLVM or false) && ghc.hasHaddock

I wonder if we should add a `doHaddock' = doHaddock && ghc.hasHaddock` or similar (same for `doHaddockInterfaces`) somewhere and use that in place of `doHaddock` in the actual builder everywhere. This would prevent derivations from failing if they pass `doHaddock = true` explicitly for whatever reason.

OTOH in this case it's not too important as `doHaddock = true` is seldomly passed.
