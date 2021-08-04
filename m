From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: use b2 from boost-build for building
Date: Wed, 04 Aug 2021 11:57:11 +0000
Message-ID: <132597.rc682547028@nixpkgs.nixlore.dev>
In-Reply-To: <132597.patch.f3a42b27e3bb@nixpkgs.nixlore.dev>
References: <132597@nixpkgs.nixlore.dev> <132597.patch.f3a42b27e3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132597#discussion_r682547028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/boost-build/default.nix b/pkgs/development/tools/boost-build/default.nix
> @@ -32,8 +50,13 @@ stdenv.mkDerivation rec {
> [...]
>      runHook preInstall
> +
>      ./b2 install --prefix="$out"
> -    ln -s b2 "$out/bin/bjam"
> +
> +    # older versions of b2 created this symlink,
> +    # which we want to support building via useBoost.
> +    test -e "$out/bin/bjam" || ln -s b2 "$out/bin/bjam"

```suggestion
    [ ! -e "$out/bin/bjam" ] && ln -s b2 "$out/bin/bjam"
```
