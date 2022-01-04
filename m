From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkShell: make it buildable
Date: Tue, 04 Jan 2022 16:53:24 +0000
Message-ID: <153194.rc778236810@nixpkgs.nixlore.dev>
In-Reply-To: <153194.rc777675310@nixpkgs.nixlore.dev>
References: <153194@nixpkgs.nixlore.dev> <153194.rc777675310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153194#discussion_r778236810
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
> @@ -41,10 +41,15 @@ stdenv.mkDerivation ({
> [...]
> -    echo "This derivation is not meant to be built, aborting";
> -    echo
> -    exit 1
> +  phases = [ "buildPhase" ];
> +
> +  buildPhase = ''
> +    echo "------------------------------------------------------------" >>$out
> +    echo " WARNING: this file existence or location is not guaranteed." >>$out

The warning is already scary enough with your changes so we don't have to add even more text.
