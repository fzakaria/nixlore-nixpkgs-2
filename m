From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plymouth: unstable-2021-10-18 -> unstable-2023-06-05
Date: Thu, 15 Jun 2023 14:18:10 +0000
Message-ID: <237908.rc1231090488@nixpkgs.nixlore.dev>
In-Reply-To: <237908.rc1231037553@nixpkgs.nixlore.dev>
References: <237908@nixpkgs.nixlore.dev> <237908.rc1231037553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237908#discussion_r1231090488
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -184,19 +191,24 @@ in
> [...]
>                    fi
>                else
>                  echo "Missing theme dependency: $theme"
>                fi
>            done
> +          # Fixup references
> +          for theme in $out/*/*.plymouth; do
> +            sed -i "s,/nix/.*/share/plymouth/themes,$out," "$theme"

Oh I remember what the issue was now. It's because of the logo/watermark. You need it in the `ImageDir` of the theme, but it's not distributed with Plymouth and we replace it with the `boot.plymouth.logo` option's value

Therefore the `ImageDir` of the Plymouth `spinner` theme needs to be patched regardless unless we want to mess around with weird derivation assumptions or impure locations
