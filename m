From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pufferpanel: build frontend from source
Date: Thu, 15 Jun 2023 09:19:08 +0000
Message-ID: <234124.rc1230711566@nixpkgs.nixlore.dev>
In-Reply-To: <234124.rc1225392784@nixpkgs.nixlore.dev>
References: <234124@nixpkgs.nixlore.dev> <234124.rc1225392784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234124#discussion_r1230711566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pufferpanel/default.nix b/pkgs/servers/pufferpanel/default.nix
> @@ -46,50 +61,52 @@ buildGoModule rec {
> [...]
> -    owner = "pufferpanel";
> -    repo = pname;
> -    rev = "v${version}";
> -    hash = "sha256-0Vyi47Rkpe3oODHfsl/7tCerENpiEa3EWBHhfTO/uu4=";
> -  };
> +  # Web UI is platform-independent but NodeJS fails to cross-compile at least
> +  # on `aarch64-linux`-to-`x86_64-linux` builds.
> +  frontend = pkgsBuildBuild.buildNpmPackage {

Those variables are for getting build or runtime versions of packages where splicing does not work aka in strings. We can take buildNpmPackage from inputs.
