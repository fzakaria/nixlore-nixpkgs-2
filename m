From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.1.1 -> 29.2.0
Date: Mon, 03 May 2021 14:30:22 +0000
Message-ID: <120930.rc625126949@nixpkgs.nixlore.dev>
In-Reply-To: <120930.rc623256513@nixpkgs.nixlore.dev>
References: <120930@nixpkgs.nixlore.dev> <120930.rc623256513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120930#discussion_r625126949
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

> Oh… We should prolly just ask on the forum then.

https://forum.palemoon.org/viewtopic.php?f=37&t=26796&p=214676#p214675

Upstream says we're installing it incorrectly, we should use `mach package` and extract the resulting archive where we need it instead of `mach install`ing everything. It makes a difference, they assured me. I'll push a WIP PR in abit where we should try to fix that.
