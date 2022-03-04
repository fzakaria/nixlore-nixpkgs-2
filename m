From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Fri, 04 Mar 2022 01:33:56 +0000
Message-ID: <162374.rc819198884@nixpkgs.nixlore.dev>
In-Reply-To: <162374.rc818802472@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev> <162374.rc818802472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374#discussion_r819198884
X-GitHub-Login: cdepillabout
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

I think this suggestion makes sense.  But on the other hand, as an end user, if I pass `doHaddock = true`, I'd expect either I get haddocks when the build finishes, or the build fails.  It could be somewhat confusing to specify `doHaddock = true`, but have the build successfully finish without building haddocks.

Either way, I'd say this potential fix probably shouldn't hold up merging in this PR.
