From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Fix regression on ARM+static when enabling hardening
Date: Sun, 07 Mar 2021 21:29:44 +0000
Message-ID: <115363.rc589091050@nixpkgs.nixlore.dev>
In-Reply-To: <115363.rc589088089@nixpkgs.nixlore.dev>
References: <115363@nixpkgs.nixlore.dev> <115363.rc589088089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115363#discussion_r589091050
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -106,7 +106,12 @@ in rec {
> [...]
>        dontAddHostSuffix = attrs ? outputHash && !noNonNativeDeps || (stdenv.noCC or false);
>        supportedHardeningFlags = [ "fortify" "stackprotector" "pie" "pic" "strictoverflow" "format" "relro" "bindnow" ];
> -      defaultHardeningFlags = if stdenv.hostPlatform.isMusl
> +                              # Musl-based platforms will keep "pie", other platforms will not.
> +      defaultHardeningFlags = if stdenv.hostPlatform.isMusl &&
> +                                # Except when:
> +                                #    - static aarch64, where compilation works, but produces segfaulting dynamically linked binaries.
> +                                #    - static armv7l, where compilation fails.

I think it may be a good idea to place the condition inside an`( with stdenv.hostPlatform; /* ... */ )` block, e.g.:
```nix
{/*...*/
      defaultHardeningFlags = if (with stdenv.hostPlatform; isMusl &&
                                # Except when:
                                #    - static aarch64, where compilation works, but produces segfaulting dynamically linked binaries.
                                #    - static armv7l, where compilation fails.
                                !((isAarch64 || isAarch32) && isStatic))
                              then supportedHardeningFlags
                              else lib.remove "pie" supportedHardeningFlags;
/*...*/}
```
