From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forge-mtg: init at 1.6.53
Date: Sat, 13 Aug 2022 08:51:01 +0000
Message-ID: <182053.rc945114953@nixpkgs.nixlore.dev>
In-Reply-To: <182053.rc924107942@nixpkgs.nixlore.dev>
References: <182053@nixpkgs.nixlore.dev> <182053.rc924107942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182053#discussion_r945114953
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/forge-mtg/default.nix b/pkgs/games/forge-mtg/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://releases.cardforge.org/forge/forge-gui-desktop/${version}/forge-gui-desktop-${version}.tar.bz2";
> +    sha256 = "sha256-rRb4PevxKMw4GN0q1oMRRsXQfgZhrNrJ3S++CuctRvA=";
> +  };
> +  sourceRoot = ".";
> +
> +  dontBuild = true;

Not directly. I had some bad experiences attempting to package Gradle applications and packaging the byte-code still seems to be the prevalent mode of packaging Java applications in nixpkgs, so I went with the upstream release first.

But since you suggested it, I also gave mvn2nix+mavenBuild a quick test-drive, but we run into two issues:

1. Maven central frequently sends a TCP reset when dependencies are fetched using curl (via `fetchurl`), so the build took about 10 retries before all dependencies had been fetched.
2. Building the resulting derivation fails due to missing dependencies (perhaps related to the multi-project POM or a similar limitation of mvn2nix).

Next, I gave the more classical approach of running `mvn package -Dmaven.repo.local=$out` a shot. Here the build will fail due to the project depending on launch4j. launch4j tries to run a native binary as part of the package phase and of course that binary is linked against some libraries in `/usr/lib`. However, once we patch out launch4j, things seem to work as expected.

Could you give this another look if time permits?
