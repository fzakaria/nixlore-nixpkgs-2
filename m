From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost: fix cross-compile support
Date: Thu, 25 Feb 2021 22:07:04 +0000
Message-ID: <114411.rc583235601@nixpkgs.nixlore.dev>
In-Reply-To: <114411.patch.8978e4bde001@nixpkgs.nixlore.dev>
References: <114411@nixpkgs.nixlore.dev> <114411.patch.8978e4bde001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114411#discussion_r583235601
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -124,15 +124,20 @@ stdenv.mkDerivation {
>      extraPrefix = "libs/context/";
>    })
>    ++ optional (and (versionAtLeast version "1.70") (!versionAtLeast version "1.73")) ./cmake-paths.patch
> -  ++ optional (versionAtLeast version "1.73") ./cmake-paths-173.patch;
> +  ++ optional (versionAtLeast version "1.73") ./cmake-paths-173.patch
> +  ++ optional (stdenv.hostPlatform != stdenv.buildPlatform) (

```suggestion
  ++ [
```

I'm of the opinion that these patches should be applied unconditionally - see https://github.com/NixOS/nixpkgs/pull/105478#discussion_r579573484. This is especially true for boost, which already has a lot of potentially conflicting downstream patches.
