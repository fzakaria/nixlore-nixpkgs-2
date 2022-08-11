From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: fix theme dependency resolution in systemd stage 1
Date: Thu, 11 Aug 2022 02:30:29 +0000
Message-ID: <179619.rc943052965@nixpkgs.nixlore.dev>
In-Reply-To: <179619.patch.348b88545c26@nixpkgs.nixlore.dev>
References: <179619@nixpkgs.nixlore.dev> <179619.patch.348b88545c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179619#discussion_r943052965
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -184,9 +184,14 @@ in
> [...]
> +          for theme in $(grep -hRo '/etc/plymouth/themes/.*$' $out | xargs -n1 basename); do
> +              if [[ -d "${themesEnv}/share/plymouth/themes/$theme" ]]; then
> +                  if [[ ! -d "$out/$theme" ]]; then
> +                    echo "Adding dependent theme: $theme"
> +                    cp -r "${themesEnv}/share/plymouth/themes/$theme" $out
> +                  fi
> +              else
> +                echo "Missing theme dependency: $theme"

Should we fail the build when there is a theme dependency missing?

```suggestion
                echo "Missing theme dependency: $theme"
                exit 1
```
