From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Fri, 08 Jan 2021 08:48:03 +0000
Message-ID: <106599.rc553813527@nixpkgs.nixlore.dev>
In-Reply-To: <106599.rc550907386@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev> <106599.rc550907386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#discussion_r553813527
X-GitHub-Login: FRidh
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

indeed, adding all the inputs of gnuradio to all its packages (essentially a limited form of propagation) seems a bit far. Maybe if there are documented packages that are always required, then they can be explicitly added here in `args`, but just taking in all `(native)buildInputs` is I think not OK. I typically prefer to be correct over pragmatic though.
