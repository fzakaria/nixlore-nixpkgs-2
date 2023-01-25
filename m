From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] defaultPkgConfigPackages: init
Date: Wed, 25 Jan 2023 16:14:32 +0000
Message-ID: <212282.rc1086847745@nixpkgs.nixlore.dev>
In-Reply-To: <212282.rc1086742240@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev> <212282.rc1086742240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282#discussion_r1086847745
X-GitHub-Login: Ericson2314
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

Yeah I don't know the details of ofborg, but I thought the overriding was just for the top-level tests? I would think if the individual package is an unsupported systems, then ofborg would just skip the test too, which is fine?
