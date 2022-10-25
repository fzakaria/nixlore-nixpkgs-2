From: "NULLx76" <NULLx76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: init at unstable-2022-08-23
Date: Tue, 25 Oct 2022 10:27:16 +0000
Message-ID: <191058.rc1004295611@nixpkgs.nixlore.dev>
In-Reply-To: <191058.patch.c03626c2e347@nixpkgs.nixlore.dev>
References: <191058@nixpkgs.nixlore.dev> <191058.patch.c03626c2e347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191058#discussion_r1004295611
X-GitHub-Login: NULLx76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/catppuccin-cursors/default.nix b/pkgs/data/icons/catppuccin-cursors/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    palette = [ "Frappe" "Latte" "Macchiato" "Mocha" ];
> +    color = [ "Blue" "Dark" "Flamingo" "Green" "Lavender" "Light" "Maroon" "Mauve" "Peach" "Pink" "Red" "Rosewater" "Sapphire" "Sky" "Teal" "Yellow" ];
> +  };
> +  product = lib.attrsets.cartesianProductOfSets dimensions;
> +  variantName = { palette, color }: (lib.strings.toLower palette) + color;
> +  variants = map variantName product;
> +in
> +stdenvNoCC.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation {
```
doesn't need to be recursive I think
