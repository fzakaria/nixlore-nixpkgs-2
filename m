From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grass: 7.8.6 -> 8.0.1
Date: Thu, 28 Apr 2022 11:54:46 +0000
Message-ID: <165324.rc860800172@nixpkgs.nixlore.dev>
In-Reply-To: <165324.patch.699a5dd47085@nixpkgs.nixlore.dev>
References: <165324@nixpkgs.nixlore.dev> <165324.patch.699a5dd47085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165324#discussion_r860800172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
> @@ -68,41 +68,15 @@ stdenv.mkDerivation rec {
> [...]
> -      temporal/t.select/t.select.py
> -    for d in gui lib scripts temporal tools; do
> -      patchShebangs $d
> +    for f in $(find . -name '*.py'); do
> +      chmod +x $f
>      done
> +
> +    patchShebangs */

```suggestion
    patchShebangs **/*.py
```
or do we want to also patch other files?
