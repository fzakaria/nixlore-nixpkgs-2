From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.47.0 -> 0.48.0
Date: Tue, 19 Sep 2023 15:19:30 +0000
Message-ID: <245433.rc1330309302@nixpkgs.nixlore.dev>
In-Reply-To: <245433.patch.43b997dc30a9@nixpkgs.nixlore.dev>
References: <245433@nixpkgs.nixlore.dev> <245433.patch.43b997dc30a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245433#discussion_r1330309302
X-GitHub-Login: azahi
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

Are you sure this flag is correctly picked up by CMake?
