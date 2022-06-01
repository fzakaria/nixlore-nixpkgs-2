From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigervnc: add support for darwin
Date: Wed, 01 Jun 2022 00:17:51 +0000
Message-ID: <173797.rc886225444@nixpkgs.nixlore.dev>
In-Reply-To: <173797.rc886083105@nixpkgs.nixlore.dev>
References: <173797@nixpkgs.nixlore.dev> <173797.rc886083105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173797#discussion_r886225444
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/tigervnc/default.nix b/pkgs/tools/admin/tigervnc/default.nix
> @@ -31,14 +44,24 @@ stdenv.mkDerivation rec {
> [...]
> +    # On Mac, do not build a .dmg
> +    # (remove the commands starting with hdiutil up through the second
> +    #  occurrence of $VERSION.dmg)
> +    # Instead, copy the .app to the source dir
> +    tmpfile=$(mktemp)
> +    cp release/makemacapp.in "$tmpfile"
> +    awk 'BEGIN { del=0 } /hdiutil/ { del=2 } del<=0 { print } /$VERSION.dmg/ { del -= 1 }' "$tmpfile" >release/makemacapp.in
> +    rm "$tmpfile"

I forgot that gawk allows for inplace modification, switched to that with latest force push rather than adding sponge if that's okay.
