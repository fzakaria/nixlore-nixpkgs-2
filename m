From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.47.0 -> 0.48.0
Date: Tue, 10 Oct 2023 08:55:02 +0000
Message-ID: <245433.rc1351928367@nixpkgs.nixlore.dev>
In-Reply-To: <245433.rc1330309302@nixpkgs.nixlore.dev>
References: <245433@nixpkgs.nixlore.dev> <245433.rc1330309302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245433#discussion_r1351928367
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
> @@ -1,79 +1,73 @@
> [...]
> -      rev = version;
> -      sha256 = "sha256-uQ4X8F8nmagbcFh0KexrmnhHIXFSB3A1CCnjPVeHL3Q=";
> -    };
> -    patches = [];
> -    cmakeFlags = (old.cmakeFlags or []) ++ [
> +  bullet' = bullet.overrideDerivation (old: {
> +    cmakeFlags = (old.cmakeFlags or [ ]) ++ [
> +      "-Wno-dev"

`-Wno-dev` is just to shut it up as it's super noisy with tons of warnings
