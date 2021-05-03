From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.1.1 -> 29.2.0
Date: Mon, 03 May 2021 20:04:10 +0000
Message-ID: <120930.rc625333901@nixpkgs.nixlore.dev>
In-Reply-To: <120930.rc623256513@nixpkgs.nixlore.dev>
References: <120930@nixpkgs.nixlore.dev> <120930.rc623256513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120930#discussion_r625333901
X-GitHub-Login: OPNA2608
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

> Well I just woke up so mah brain may be fetching obsolete data. If so, sorry about that.

Let's leave the past in the past. Negative things stays in your head longer than positive ones. They apologised and that's that, I wouldn't take it personal. ¯\\\_(ツ)\_/¯

They decided that `install` is preferred & deleting the SDK cruft to match what `package` would produce is fine.
