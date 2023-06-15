From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plymouth: unstable-2021-10-18 -> unstable-2023-06-05
Date: Thu, 15 Jun 2023 13:42:05 +0000
Message-ID: <237908.rc1231037553@nixpkgs.nixlore.dev>
In-Reply-To: <237908.patch.7fb397525677@nixpkgs.nixlore.dev>
References: <237908@nixpkgs.nixlore.dev> <237908.patch.7fb397525677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237908#discussion_r1231037553
X-GitHub-Login: ElvishJerricco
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

again, *technically* the store isn't necessarily in `/nix/store`. I also *kind of* wonder if we can allow these files to be in their original locations in initrd rather than patching their locations here with `sed`. If the list of files is dynamic, that's a bit tricky, but still doable with a derivation that creates symlinks to the specific files we need. EDIT I guess that only works for `makeInitrdNG` though
