From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomlplusplus: apply fix for detect_voidp_size when building tomlplusplus
Date: Wed, 03 May 2023 13:09:51 +0000
Message-ID: <229669.rc1183665708@nixpkgs.nixlore.dev>
In-Reply-To: <229669.patch.41a5d6578054@nixpkgs.nixlore.dev>
References: <229669@nixpkgs.nixlore.dev> <229669.patch.41a5d6578054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229669#discussion_r1183665708
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tomlplusplus/default.nix b/pkgs/development/libraries/tomlplusplus/default.nix
> @@ -4,8 +4,23 @@
> [...]
>  , fetchFromGitHub
> +, fetchpatch
>  }:
>  
> +# Fix regression in precomputing CMAKE_SIZEOF_VOID_P
> +# See https://github.com/mesonbuild/meson/pull/11761
> +let fixedMeson =
> +      meson.overrideAttrs (

I think you need to do this, so the right meson is used when cross-compiling:

```suggestion
      buildPackages.meson.overrideAttrs (
```
