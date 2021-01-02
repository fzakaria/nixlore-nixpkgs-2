From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Sat, 02 Jan 2021 18:25:22 +0000
Message-ID: <106599.rc550907386@nixpkgs.nixlore.dev>
In-Reply-To: <106599.patch.650ee258fde0@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev> <106599.patch.650ee258fde0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#discussion_r550907386
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/mkDerivation.nix b/pkgs/development/gnuradio-modules/mkDerivation.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +let
> +  args_ = {
> +    enableParallelBuilding = args.enableParallelBuilding or true;
> +    nativeBuildInputs = (args.nativeBuildInputs or []) ++ unwrapped.nativeBuildInputs;
> +    buildInputs = (args.buildInputs or []) ++ unwrapped.buildInputs ++ [ unwrapped ];
> +  };
> +in mkDerivation (args // args_)

This is something I don't feel entirely confident with - adding all of those `buildInputs` unconditionally. Is it too verbose? As part of that, `cmake` is added as well, which influences the default build system stdenv will try to build the derivation with. Maybe there should be a `buildGnuradioPackage` and `buildGnuradioApplication` with different behaviors? 

OTH, the situation with most applications and gnuradio plugins as of currently - they need almost all of those deps and some of them don't even list the deps they need in their readme because they expect them to be present if you have Gnuradio installed.
