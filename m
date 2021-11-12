From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: enable failglob
Date: Fri, 12 Nov 2021 14:31:18 +0000
Message-ID: <142860.rc748331639@nixpkgs.nixlore.dev>
In-Reply-To: <142860.patch.25e01fa3156f@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev> <142860.patch.25e01fa3156f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860#discussion_r748331639
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
> @@ -283,19 +291,14 @@ postInstall() {
> [...]
> -
> -    # Two identical man pages are shipped (moving and compressing is done later)
> -    for i in "$out"/share/man/man1/*g++.1; do
> -        if test -e "$i"; then
> -            man_prefix=`echo "$i" | sed "s,.*/\(.*\)g++.1,\1,"`
> -            ln -sf "$man_prefix"gcc.1 "$i"
> -        fi
> -    done

Are you sure this can be safely removed? It seems eed46887ca8b4b4f0fe473e32e042c0ee3a6eee5 had a good reason for that.

Cc: @iamthememory
