From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-fonts: add font selection parameter
Date: Wed, 16 Nov 2022 21:37:58 +0000
Message-ID: <201556.rc1024530671@nixpkgs.nixlore.dev>
In-Reply-To: <201556.patch.2d2477fc2ef4@nixpkgs.nixlore.dev>
References: <201556@nixpkgs.nixlore.dev> <201556.patch.2d2477fc2ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201556#discussion_r1024530671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/google-fonts/default.nix b/pkgs/data/fonts/google-fonts/default.nix
> @@ -31,13 +39,27 @@ stdenvNoCC.mkDerivation {
> [...]
>      rm -r ofl/adobeblank
>      dest=$out/share/fonts/truetype
> +  '' + (if fonts == [] then ''
>      find . -name '*.ttf' -exec install -m 444 -Dt $dest '{}' +
> -  '';
> +  '' else ''
> +    for font in $fonts; do
> +      echo $font

```suggestion
      echo "Installing $font"
```
