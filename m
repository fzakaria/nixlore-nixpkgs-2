From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_21: install from distpack archive
Date: Mon, 11 Sep 2023 05:50:26 +0000
Message-ID: <254497.rc1321021401@nixpkgs.nixlore.dev>
In-Reply-To: <254497.rc1321005542@nixpkgs.nixlore.dev>
References: <254497@nixpkgs.nixlore.dev> <254497.rc1321005542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254497#discussion_r1321021401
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

Mostly with the intent to add passthru.tests to verify that (at least) source tarball builds are identical to official releases. That is, compare `$dist/go1.21.1.src.tar.gz` to `$src`. See also https://github.com/golang/go/issues/62053

>One of the goals of Go 1.21's reproducible builds effort was to have the binaries we post on go.dev/dl match the binaries that other distributions post after building from source. Of course, to make that the case, the other distributions need to not patch the source.

Although that is not possible right now because `patches` 😅

Now that I think about it, comparing source tarball does not really make sense, especially if we eventually remove patches (e.g. by implementing required features upstream). I’ll remove `dist` output, also because files are compressed and that doesn’t really play well with Nix dependency tracking.
