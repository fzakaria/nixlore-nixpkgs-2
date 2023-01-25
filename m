From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] defaultPkgConfigPackages: init
Date: Wed, 25 Jan 2023 15:59:06 +0000
Message-ID: <212282.rc1086827469@nixpkgs.nixlore.dev>
In-Reply-To: <212282.rc1086742240@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev> <212282.rc1086742240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282#discussion_r1086827469
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -125,6 +126,14 @@ stdenv.mkDerivation rec {
>      "SHARED_MODE=1"
>    ];
>  
> +  passthru = {
> +    tests = {
> +      # NB: this may test a different variant of zlib than the package that
> +      #     carries this `tests` attribute, due to overriding.
> +      pkg-configPackages = tests.pkg-configPackages.zlib;

The point is exactly to violate layering, so that ofborg will test the relevant bit of `pkg-configPackages` when it's time to do so. I think this is the best we can achieve with the tooling we have, if we put in the effort.
