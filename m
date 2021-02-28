From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Sun, 28 Feb 2021 11:59:00 +0000
Message-ID: <114449.rc584284722@nixpkgs.nixlore.dev>
In-Reply-To: <114449.patch.fcd5b991a0bd@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.patch.fcd5b991a0bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r584284722
X-GitHub-Login: 7c6f434c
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

This ends up being an import from store, which is not allowed in restricted settings (Hydra, ofBorg, etc.) and thus also not used in Nixpkgs
