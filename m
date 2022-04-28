From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grass: 7.8.6 -> 8.0.1
Date: Thu, 28 Apr 2022 19:23:47 +0000
Message-ID: <165324.rc861241240@nixpkgs.nixlore.dev>
In-Reply-To: <165324.rc860800172@nixpkgs.nixlore.dev>
References: <165324@nixpkgs.nixlore.dev> <165324.rc860800172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165324#discussion_r861241240
X-GitHub-Login: willcohen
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

I thought this would work, but there's a fair number of additional scripts, sometimes with `.sh` but sometimes without extensions, that we'll need to patch too, so I think this needs to stay as is.
