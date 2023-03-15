From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule doesn't correctly parse CFLAGS from dependencies
Date: Wed, 15 Mar 2023 21:16:06 +0000
Message-ID: <221375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221375
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The following builds fine with `nix-shell -p go --run "go build"` after generating `go.mod` and `go.sum`.
```go
package main

import (
	"fmt"

	blst "github.com/supranational/blst/bindings/go"
)

func main() {
	agg := new(blst.P1Aggregate)
	fmt.Println(agg)
}
```


However, using [`buildGoModule`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/module.nix), we get an include error:
```
vendor/github.com/supranational/blst/bindings/go/blst.go:16:11: fatal error: 'blst.h' file not found
 #include "blst.h"
          ^~~~~~~~
1 error generated.
```

To see where this is coming from, see:
https://github.com/supranational/blst/blob/a7fd1f584d26b0ae6cdc427976ea1d8980f7e15d/bindings/go/blst.go#L13-L16
```
// #cgo CFLAGS: -I${SRCDIR}/.. -I${SRCDIR}/../../build -I${SRCDIR}/../../src -D__BLST_CGO__ -fno-builtin-memcpy -fno-builtin-memset
// #cgo amd64 CFLAGS: -D__ADX__ -mno-avx
// #cgo mips64 mips64le ppc64 ppc64le riscv64 s390x CFLAGS: -D__BLST_NO_ASM__
// #include "blst.h"
```

Here, `blst.h` is found in `${SRCDIR}/..` when doing a normal `go build` from the terminal. For some reason this doesn't work when using `buildGoModule`.

### Steps To Reproduce
I made an example repo where I pinned nixpkgs here: https://github.com/bergkvist/cflags-buildgomodule

The example is reproducible on both macOS (aarch64) and Linux (x86_64)

```nix
{ pkgs ? import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/a7cc81913bb3cd1ef05ed0ece048b773e1839e51.tar.gz";
    sha256 = "0mzqw20rj0i0wi8zbdszcm81zadmyk1mspi70bf7qkfdv201fl28";
  }) {}
}:
pkgs.buildGoModule {
  name = "cflags-buildgomodule";
  src = builtins.path {
    name = "cflags-buildgomodule";
    path = ./.;
    filter = path: type: builtins.elem (baseNameOf path) [
      "main.go"
      "go.mod"
      "go.sum"
    ];
  };
  vendorSha256 = "sha256-VJj1itAxFDBzGBWVW69FKWireAiR2G1kvdEpfHqBRiQ=";
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221375
