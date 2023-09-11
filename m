From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_21: install from distpack archive
Date: Mon, 11 Sep 2023 06:13:45 +0000
Message-ID: <254497.rc1321037519@nixpkgs.nixlore.dev>
In-Reply-To: <254497.patch.f1bdc0ad0a98@nixpkgs.nixlore.dev>
References: <254497@nixpkgs.nixlore.dev> <254497.patch.f1bdc0ad0a98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254497#discussion_r1321037519
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.21.nix b/pkgs/development/compilers/go/1.21.nix
> @@ -116,14 +110,16 @@ stdenv.mkDerivation rec {
> [...]
> +  # Go binary releases. See also https://pkg.go.dev/cmd/distpack
>    buildPhase = ''
>      runHook preBuild
>      export GOCACHE=$TMPDIR/go-cache
>      # this is compiled into the binary
>      export GOROOT_FINAL=$out/share/go
>  
> -    export PATH=$(pwd)/bin:$PATH

FWIW I think this was added to silence the part of the `cmd/dist` banner that asks to add Go to the `PATH`?
https://github.com/golang/go/blob/5eb382fc08fb32592e9585f9cb99005696a38b49/src/cmd/dist/build.go#L1877-L1879

This is not needed with `-no-banner`.
