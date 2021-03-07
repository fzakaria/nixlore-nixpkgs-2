From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Sun, 07 Mar 2021 02:41:48 +0000
Message-ID: <114449.rc588961930@nixpkgs.nixlore.dev>
In-Reply-To: <114449.patch.fcd5b991a0bd@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.patch.fcd5b991a0bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r588961930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9668,7 +9668,8 @@ in
>    gerbil = callPackage ../development/compilers/gerbil { };
>    gerbil-unstable = callPackage ../development/compilers/gerbil/unstable.nix { };
>    gerbil-support = callPackage ../development/compilers/gerbil/gerbil-support.nix { };
> -  gerbilPackages-unstable = gerbil-support.gerbilPackages-unstable; # NB: don't recurseIntoAttrs for (unstable!) libraries
> +  gerbilPackages-unstable = pkgs.gerbil-support.gerbilPackages-unstable; # NB: don't recurseIntoAttrs for (unstable!) libraries
> +  glow-lang = pkgs.gerbilPackages-unstable.glow-lang;

```suggestion
  gerbilPackages-unstable = gerbil-support.gerbilPackages-unstable; # NB: don't recurseIntoAttrs for (unstable!) libraries
  glow-lang = gerbilPackages-unstable.glow-lang;
```

or self.
