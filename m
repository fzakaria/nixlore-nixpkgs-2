From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv.mkDerivation: be less strict about check execution for cross
Date: Fri, 22 Oct 2021 08:07:11 +0000
Message-ID: <140271.rc734324183@nixpkgs.nixlore.dev>
In-Reply-To: <140271.patch.41485e7337ba@nixpkgs.nixlore.dev>
References: <140271@nixpkgs.nixlore.dev> <140271.patch.41485e7337ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140271#discussion_r734324183
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -100,8 +100,8 @@ in
>  let
>    # TODO(@oxij, @Ericson2314): This is here to keep the old semantics, remove when
>    # no package has `doCheck = true`.
> -  doCheck' = doCheck && stdenv.hostPlatform == stdenv.buildPlatform;
> -  doInstallCheck' = doInstallCheck && stdenv.hostPlatform == stdenv.buildPlatform;
> +  doCheck' = doCheck && stdenv.hostPlatform.isCompatible stdenv.buildPlatform;
> +  doInstallCheck' = doInstallCheck && stdenv.hostPlatform.isCompatible stdenv.buildPlatform;

This is technically incorrect with the current form of isCompatible, since isCompatible only takes the hardware into account and reports true for platforms which require a reboot to switch modes. E.g. it reports powerpc64 and powerpc64le as compatible, but the endianness can only be set on boot.

I think it would make sense to narrow our definition of isCompatible to not require reboots etc. AFAICT the only other use is in stdenv bootstrap, and the narrowed form would be more correct there as well
