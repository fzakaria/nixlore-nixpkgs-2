From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: add cuda support
Date: Sat, 07 May 2022 18:37:29 +0000
Message-ID: <171959.rc867381672@nixpkgs.nixlore.dev>
In-Reply-To: <171959.rc867378536@nixpkgs.nixlore.dev>
References: <171959@nixpkgs.nixlore.dev> <171959.rc867378536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959#discussion_r867381672
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -228,14 +237,35 @@ stdenv.mkDerivation rec {
> [...]
> +        # these transitively link in libcuda, so we can't run them if arrow
> +        # is being built with cuda support
> +        "arrow-flight-internals-test"
> +        "arrow-flight-sql-test"
> +        "arrow-flight-test"
> +        "plasma-client-tests"
> +        "plasma-external-store-tests"
> +        "plasma-serialization-tests"

You can see how pytorch uses this trick [here](https://cs.github.com/nathyong/nixpkgs/blob/63684d50be5f52764c1e866db52cb623df346f76/pkgs/development/python-modules/pytorch/default.nix#L20), albeit with the outdated `cudatoolkit` package.
