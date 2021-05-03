From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.1.1 -> 29.2.0
Date: Mon, 03 May 2021 21:12:54 +0000
Message-ID: <120930.rc625371691@nixpkgs.nixlore.dev>
In-Reply-To: <120930.rc623256513@nixpkgs.nixlore.dev>
References: <120930@nixpkgs.nixlore.dev> <120930.rc623256513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120930#discussion_r625371691
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
> @@ -112,24 +170,42 @@ in stdenv.mkDerivation rec {
> [...]
>        n=''${iconname//[^0-9]/}
>        size=$n"x"$n
>        install -Dm644 ./palemoon/branding/official/$iconname.png $out/share/icons/hicolor/$size/apps/palemoon.png
>      done
> +
> +    # Remove unneeded SDK data from installation
> +    # TODO: move to a separate output?
> +    rm -rf $out/{include,share/idl,lib/palemoon-devel-${version}}

Less bad! Then, everything is OK after all.
