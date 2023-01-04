From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio_1: fix output references
Date: Wed, 04 Jan 2023 15:14:33 +0000
Message-ID: <208429.rc1061587825@nixpkgs.nixlore.dev>
In-Reply-To: <208429.patch.df3673d17beb@nixpkgs.nixlore.dev>
References: <208429@nixpkgs.nixlore.dev> <208429.patch.df3673d17beb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208429#discussion_r1061587825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencolorio/1.x.nix b/pkgs/development/libraries/opencolorio/1.x.nix
> @@ -33,7 +33,12 @@ stdenv.mkDerivation rec {
> [...]
>    postInstall = ''
> -    mkdir -p $bin/bin; mv $out/bin $bin/
> +    moveToOutput bin "$bin"
> +    moveToOutput cmake "$dev"
> +    moveToOutput OpenColorIOConfig.cmake "$dev"
> +
> +    substituteInPlace "$dev/cmake/OpenColorIO-release.cmake" \
> +      --replace "$out/bin" "$bin/bin"

```suggestion
    substituteInPlace OpenColorIO-release.cmake \
      --replace "$out/bin" "$bin/bin"

    moveToOutput OpenColorIOConfig.cmake "$dev"
```
so we don't need to know the path of the cmake file
