From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grass: 7.8.6 -> 8.0.1
Date: Wed, 13 Apr 2022 12:18:52 +0000
Message-ID: <165324.rc849416153@nixpkgs.nixlore.dev>
In-Reply-To: <165324.rc849333296@nixpkgs.nixlore.dev>
References: <165324@nixpkgs.nixlore.dev> <165324.rc849333296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165324#discussion_r849416153
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
> @@ -68,41 +68,17 @@ stdenv.mkDerivation rec {
> [...]
> -    for d in gui lib scripts temporal tools; do
> +    for f in $(find . -name '*.py'); do
> +      chmod +x $f
> +    done
> +
> +    for d in $(find . -type d); do
>        patchShebangs $d
>      done

It absolutely would, I was just stuck in the existing for loop syntax and didn't stop to question its relevance. Change made with latest force push.
