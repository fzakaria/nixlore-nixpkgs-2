From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_21: install from distpack archive
Date: Mon, 11 Sep 2023 05:33:16 +0000
Message-ID: <254497.rc1321011267@nixpkgs.nixlore.dev>
In-Reply-To: <254497.patch.f1bdc0ad0a98@nixpkgs.nixlore.dev>
References: <254497@nixpkgs.nixlore.dev> <254497.patch.f1bdc0ad0a98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254497#discussion_r1321011267
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.21.nix b/pkgs/development/compilers/go/1.21.nix
> @@ -132,34 +131,24 @@ stdenv.mkDerivation rec {
> [...]
>      runHook preInstall
> -    mkdir -p $GOROOT_FINAL
> -    cp -a bin pkg src lib misc api doc go.env $GOROOT_FINAL
> -    mkdir -p $out/bin
> -    ln -s $GOROOT_FINAL/bin/* $out/bin
> +
> +    mkdir -p $out/{share,bin}
> +    tar -C $out/share -x -z -f "pkg/distpack/$(sed 1q VERSION).$GOOS-$GOARCH.tar.gz"

Is there a reason to read the version from the file when we already know what the version is?

```suggestion
    tar -C $out/share -x -z -f "pkg/distpack/go${version}.$GOOS-$GOARCH.tar.gz"
```
