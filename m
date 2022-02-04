From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcWithPackages: throw on old override interface
Date: Fri, 04 Feb 2022 11:05:02 +0000
Message-ID: <156971.rc799369497@nixpkgs.nixlore.dev>
In-Reply-To: <156971.patch.fb6a993fd311@nixpkgs.nixlore.dev>
References: <156971@nixpkgs.nixlore.dev> <156971.patch.fb6a993fd311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156971#discussion_r799369497
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -164,5 +164,20 @@ symlinkJoin {
> [...]
> +        (ghc.withPackages (p: [ p.my-package ])).override { withLLLVM = true; }
> +
> +      use
> +
> +        (ghc.withPackages.override { useLLVM = true; }) (p: [ p.my-package ])
> +
> +      Also note that withLLVM has been renamed to useLLVM for consistency with
> +      the GHC Nix expressions.'';

I guess it is somewhat unfortunate to have a breaking change (I also didn't catch this on the original PR), but this is a really nice error message and I think does a good job of explaining what users need to do to fix the breakage.
