From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix aarch64-darwin build
Date: Mon, 14 Nov 2022 07:59:21 +0000
Message-ID: <193589.rc1021173066@nixpkgs.nixlore.dev>
In-Reply-To: <193589.patch.e3a7c410a77f@nixpkgs.nixlore.dev>
References: <193589@nixpkgs.nixlore.dev> <193589.patch.e3a7c410a77f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193589#discussion_r1021173066
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
> @@ -16,9 +17,17 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "https://github.com/jemalloc/jemalloc/releases/download/${version}/${pname}-${version}.tar.bz2";
> -    sha256 = "sha256-LbgtHnEZ3z5xt2QCGbbf6EeJvAU3mDw7esT3GJrs/qo=";
> +    hash = "sha256-LbgtHnEZ3z5xt2QCGbbf6EeJvAU3mDw7esT3GJrs/qo=";

Please don't use `hash =`, some tools are not working with it yet.

```suggestion
    sha256 = "sha256-LbgtHnEZ3z5xt2QCGbbf6EeJvAU3mDw7esT3GJrs/qo=";
```
