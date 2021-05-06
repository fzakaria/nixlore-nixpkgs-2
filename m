From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8: Fix darwin build
Date: Thu, 06 May 2021 21:09:41 +0000
Message-ID: <120936.rc627766493@nixpkgs.nixlore.dev>
In-Reply-To: <120936.patch.360abc8e2a66@nixpkgs.nixlore.dev>
References: <120936@nixpkgs.nixlore.dev> <120936.patch.360abc8e2a66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120936#discussion_r627766493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/v8/default.nix b/pkgs/development/libraries/v8/default.nix
> @@ -75,16 +80,24 @@ stdenv.mkDerivation rec {
> [...]
> +  '') + (lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace build/config/compiler/compiler.gni \
> +      --replace 'strip_absolute_paths_from_debug_symbols = true' \
> +                'strip_absolute_paths_from_debug_symbols = false'
> +    substituteInPlace build/config/compiler/BUILD.gn \
> +      --replace 'current_toolchain == host_toolchain || !use_xcode_clang' \
> +                'false'
> +  '');

```suggestion
  '' + lib.optionalString stdenv.isDarwin ''
    substituteInPlace build/config/compiler/compiler.gni \
      --replace 'strip_absolute_paths_from_debug_symbols = true' \
                'strip_absolute_paths_from_debug_symbols = false'
    substituteInPlace build/config/compiler/BUILD.gn \
      --replace 'current_toolchain == host_toolchain || !use_xcode_clang' \
                'false'
  '';
```
