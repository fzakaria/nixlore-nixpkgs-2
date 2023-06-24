From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.19.0 -> 0.20.0
Date: Sat, 24 Jun 2023 00:34:45 +0000
Message-ID: <239389.rc1240545246@nixpkgs.nixlore.dev>
In-Reply-To: <239389.patch.c0132f22e935@nixpkgs.nixlore.dev>
References: <239389@nixpkgs.nixlore.dev> <239389.patch.c0132f22e935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239389#discussion_r1240545246
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
> @@ -65,15 +39,18 @@ in mkDerivation {
> [...]
>      # remove empty scripts
>      rm "$out/share/sddm/scripts/Xsetup" "$out/share/sddm/scripts/Xstop"
> +
>      for f in $out/share/sddm/themes/**/theme.conf ; do
> -      substituteInPlace $f \
> -        --replace 'background=' "background=$(dirname $f)/"
> +     substituteInPlace $f \
> +       --replace 'background=' "background=$(dirname $f)/"

This indentation seems incorrect. Accidental change?
