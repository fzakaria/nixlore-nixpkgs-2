From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] herwig: 7.2.2 -> 7.2.3
Date: Fri, 22 Jul 2022 03:00:43 +0000
Message-ID: <182412.rc927248833@nixpkgs.nixlore.dev>
In-Reply-To: <182412.patch.09649a5fdbc7@nixpkgs.nixlore.dev>
References: <182412@nixpkgs.nixlore.dev> <182412.patch.09649a5fdbc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182412#discussion_r927248833
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/herwig/default.nix b/pkgs/development/libraries/physics/herwig/default.nix
> @@ -15,6 +15,12 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  # Fix failing "make install" being unable to find HwEvtGenInterface.so
> +  prePatch = ''
> +    substituteInPlace src/defaults/decayers.in.in \
> +      --replace "read EvtGenDecayer.in" ""
> +  '';
> +
>    postPatch = ''

This just should go in `postPatch`.
