From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Sun, 07 Mar 2021 15:43:55 +0000
Message-ID: <114449.rc589048303@nixpkgs.nixlore.dev>
In-Reply-To: <114449.rc584284722@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.rc584284722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r589048303
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/gerbil-support.nix b/pkgs/development/compilers/gerbil/gerbil-support.nix
> @@ -1,53 +1,112 @@
> [...]
> +selfPop (gerbil-support: with gerbil-support; {
> +  inherit POP;
> +
> +  prePackages-unstable =
> +    let names = ["gerbil-libp2p" "smug-gerbil"
> +                 "gerbil-utils" "gerbil-crypto" "gerbil-poo" "gerbil-persist" "gerbil-ethereum"
> +                 "glow-lang"];
> +        pk = name: callPackage "${./.}/${name}.nix" (unpop prePackage-defaults);

OK, so how am I supposed to import from `./foo.nix` ?
