From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: add cuda support
Date: Sat, 07 May 2022 18:02:35 +0000
Message-ID: <171959.rc867378536@nixpkgs.nixlore.dev>
In-Reply-To: <171959.patch.53e27508061e@nixpkgs.nixlore.dev>
References: <171959@nixpkgs.nixlore.dev> <171959.patch.53e27508061e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959#discussion_r867378536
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

If these tests dynamically link against libcuda.so but don't actually invoke `cuInit` you may be able to get away with using the "stub" version of libcuda.so provided in CUDA...

But I don't think that ought to be a blocker for merging this.
