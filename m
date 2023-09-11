From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_21: install from distpack archive
Date: Mon, 11 Sep 2023 05:54:57 +0000
Message-ID: <254497.rc1321024011@nixpkgs.nixlore.dev>
In-Reply-To: <254497.rc1321005542@nixpkgs.nixlore.dev>
References: <254497@nixpkgs.nixlore.dev> <254497.rc1321005542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254497#discussion_r1321024011
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.21.nix b/pkgs/development/compilers/go/1.21.nix
> @@ -132,34 +131,24 @@ stdenv.mkDerivation rec {
> [...]
> -    mkdir -p $out/bin
> -    ln -s $GOROOT_FINAL/bin/* $out/bin
> +
> +    mkdir -p $out/{share,bin}
> +    tar -C $out/share -x -z -f "pkg/distpack/$(sed 1q VERSION).$GOOS-$GOARCH.tar.gz"
> +    ln -s $out/share/go/bin/* $out/bin
> +
> +    cp -a pkg/distpack $dist

Removed `dist` output.
