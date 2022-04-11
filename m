From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: 2.4.6 -> 2.4.7
Date: Mon, 11 Apr 2022 22:21:28 +0000
Message-ID: <167071.rc847787219@nixpkgs.nixlore.dev>
In-Reply-To: <167071.patch.dfb616bf5ee3@nixpkgs.nixlore.dev>
References: <167071@nixpkgs.nixlore.dev> <167071.patch.dfb616bf5ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167071#discussion_r847787219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
> @@ -37,12 +35,21 @@ stdenv.mkDerivation rec {
> [...]
>    # "fixed" path in generated files!
>    dontPatchShebangs = true;
>  
> +  # libtool commit da2e352735722917bf0786284411262195a6a3f6 changed
> +  # the shebang from `/bin/sh` (which is a special sandbox exception)
> +  # to `/usr/bin/env sh`, meaning that we now need to patch shebangs
> +  # in libtoolize and ltmain.sh since `dontPatchShebangs` is set:
> +  preConfigure = ''

```suggestion
  postPatch = ''
```
