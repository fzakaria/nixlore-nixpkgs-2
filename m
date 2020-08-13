From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] z3: Add Java Bindings
Date: Thu, 13 Aug 2020 11:39:06 +0000
Message-ID: <92096.rc469888288@nixpkgs.nixlore.dev>
In-Reply-To: <92096.rc469870911@nixpkgs.nixlore.dev>
References: <92096@nixpkgs.nixlore.dev> <92096.rc469870911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92096#discussion_r469888288
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
> @@ -11,22 +19,23 @@ stdenv.mkDerivation rec {
> [...]
> -    mv $out/include      $dev/include
> -
> +    mkdir -p $dev $lib
> +    mv $out/lib     $lib/lib
> +    mv $out/include $dev/include
> +  '' + optionalString pythonBindings ''
> +    mkdir -p $python/lib
> +    mv $out/lib/python* $python/lib/

Hey there! Thanks for suggesting a fix. I am new to Nix and writing derivations. Could you please briefly explain why you are suggesting this change? Thank you.
