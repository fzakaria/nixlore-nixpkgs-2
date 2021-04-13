From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixStatic: set derivation name to "nix-static-${version}"
Date: Tue, 13 Apr 2021 10:07:59 +0000
Message-ID: <119310.c818618103@nixpkgs.nixlore.dev>
In-Reply-To: <119310@nixpkgs.nixlore.dev>
References: <119310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119310#issuecomment-818618103
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since `overrideDerivation` is evil, maybe this could be fixed at the source, namely in the `nix` derivation? I.e. do
>
> ```
> name = "nix" + (if enableStatic then "-static" else "");
> ```
Hm, I'm not sure. I see this renaming mainly as workaround, I don't think we necessarily need to reflect static compilation in all cases in the derivation name, i. e. I don't see why the derivation name for `pkgsStatic.nix` should be `nix-static-2.3.10-x86_64-unknown-linux-musl` as well since we don't do anything similar for any package in that set (as far as I know).

> and somehow prevent the `x86_64-unknown-linux-musl` part from being appended (which is probably a bug in itself, since that stuff shouldn't be in the version attribute).

It is not actually in the version attribute, only in the `name` attribute because `dontAddHostSuffix == false` in <https://github.com/NixOS/nixpkgs/blob/14773ce5e7dfc931663578f8097432ab1d12e4b3/pkgs/stdenv/generic/make-derivation.nix#L203>

I'd say this is expected behavior since we do use the cross compilation infrastructure for building `pkgsStatic`, but it is less than ideal. Maybe we can put the host suffix before the version attribute? (cc @Ericson2314 @matthewbauer) or alternatively somehow make `mkDerivation` not append the suffix in `pkgs/top-level/static.nix`.
