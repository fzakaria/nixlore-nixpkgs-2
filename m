From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: fix cross, enable ppc64le
Date: Sun, 04 Oct 2020 19:00:13 +0000
Message-ID: <99511.c703300237@nixpkgs.nixlore.dev>
In-Reply-To: <99511@nixpkgs.nixlore.dev>
References: <99511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99511#issuecomment-703300237
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, well I agree it doesn't make sense, but without the targetcc hack, `pkgsCross.powernv.go` fails to build with
```
Building Go cmd/dist using /nix/store/5z4x1875l94bb66jk9zin41am0664xw0-go-bootstrap/share/go. ()
go tool dist: cannot invoke C compiler "/nix/store/ixanm098dmc7nyxmnp7jb3gcypcsm816-gcc-debug-wrapper-9.3.0/bin/cc": exit status 1

Go needs a system C compiler for use with cgo.
To set a C compiler, set CC=the-compiler.
To disable cgo, set CGO_ENABLED=0.

Command output:

/nix/store/ixanm098dmc7nyxmnp7jb3gcypcsm816-gcc-debug-wrapper-9.3.0/bin/cc: line 195: /nix/store/mvn4chpqxmaab4ccldinjyis1nffrpwz-gcc-debug-9.3.0-powerpc64le-unknown-linux-gnu/bin/gcc: cannot execute binary file: Exec format error
```
