From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-watch: from 7.6.1 to 7.8.0 + fix builds
Date: Wed, 28 Apr 2021 01:10:27 +0000
Message-ID: <120953.rc621734480@nixpkgs.nixlore.dev>
In-Reply-To: <120953.rc621732292@nixpkgs.nixlore.dev>
References: <120953@nixpkgs.nixlore.dev> <120953.rc621732292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120953#discussion_r621734480
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-watch/default.nix b/pkgs/development/tools/rust/cargo-watch/default.nix
> @@ -1,26 +1,31 @@
> [...]
> +    sha256 = "sha256:11sz55pf5hnmd0iq8wcdkn1dhrrpgnwzv93z3bj2di09v7mld0fg";
>    };
>  
> -  cargoSha256 = "sha256-ku+tI0DIofV0EZ413sPjbJDUSqwTxiT8NWBeURrJW1k=";
> +  cargoSha256 = "sha256:0p3wqald5ma3iw2nkk5wm62g6krmyzii65y3swjwi7j98rh1jgwq";
>  
> -  buildInputs = lib.optional stdenv.isDarwin CoreServices;
> +  buildInputs = lib.optional stdenv.isDarwin [

I'll admit I don't know the difference, but `lib.optional` seems to work in both cases.
I did find this: https://discourse.nixos.org/t/lib-optional-considered-harmful/7081

Poking around some more, looks like `lib.optional` implicitly wraps its final argument up as a list, which would result in `lib.optionals stdenv.isDarwin [ CoreServices libiconv ]` evaluating to `[ [ CoreServices libiconv ] ]`. I'll replace `lib.optional` with `lib.optionals`.
