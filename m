From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.watchdog: fix darwin-x86_64 build
Date: Wed, 18 May 2022 15:56:28 +0000
Message-ID: <171388.rc876073710@nixpkgs.nixlore.dev>
In-Reply-To: <171388.patch.2e37657b6374@nixpkgs.nixlore.dev>
References: <171388@nixpkgs.nixlore.dev> <171388.patch.2e37657b6374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171388#discussion_r876073710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/watchdog/default.nix b/pkgs/development/python-modules/watchdog/default.nix
> @@ -20,6 +20,10 @@ buildPythonPackage rec {
>      sha256 = "sha256-P9R4FTU76cRO68lMwo/iaysMW9iJ2vxKWny9+SQUNIA=";
>    };
>  
> +  patches = lib.optionals (stdenv.isDarwin && !stdenv.isAarch64) [

Can we make this unconditional?
