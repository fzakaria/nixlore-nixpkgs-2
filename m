From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: use b2 from boost-build for building
Date: Wed, 04 Aug 2021 11:59:38 +0000
Message-ID: <132597.rc682548528@nixpkgs.nixlore.dev>
In-Reply-To: <132597.patch.d20aa4955d4c@nixpkgs.nixlore.dev>
References: <132597@nixpkgs.nixlore.dev> <132597.patch.d20aa4955d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132597#discussion_r682548528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/default.nix b/pkgs/development/libraries/boost/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +let
> +  # for boost 1.55 we need to use 1.56's b2
> +  # since 1.55's build system is not working
> +  # with our derivation
> +  useBoost156 = {
> +    version = "1.56.0";
> +    src = fetchurl {
> +      url = "mirror://sourceforge/boost/boost_1_56_0.tar.bz2";

```suggestion
  useBoost156 = rec {
    version = "1.56.0";
    src = fetchurl {
      url = "mirror://sourceforge/boost/boost_${replaceStrings ["."] ["_"] version}.tar.bz2";
```
