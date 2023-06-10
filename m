From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pufferpanel: build frontend from source
Date: Sat, 10 Jun 2023 14:22:03 +0000
Message-ID: <234124.rc1225392784@nixpkgs.nixlore.dev>
In-Reply-To: <234124.patch.da4bcf47c5d0@nixpkgs.nixlore.dev>
References: <234124@nixpkgs.nixlore.dev> <234124.patch.da4bcf47c5d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234124#discussion_r1225392784
X-GitHub-Login: tie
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

I’m not really sure if this should be `buildPackages` or `pkgsBuildBuild`, and whether using one over another would make a difference in this case.

```
$ rg buildPackages | wc -l
1210
$ rg pkgsBuildBuild | wc -l
115
```

Apparently `pkgsBuildBuild` is not used that much?

@SuperSandro2000 could you help me with that?
