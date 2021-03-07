From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Sun, 07 Mar 2021 15:48:39 +0000
Message-ID: <114449.rc589048998@nixpkgs.nixlore.dev>
In-Reply-To: <114449.rc588961930@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.rc588961930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r589048998
X-GitHub-Login: fare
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

self? well, `self` is called `pkgs` in this file, and that's why I'm using it—for extensibility, which I rely on in my extensions.
