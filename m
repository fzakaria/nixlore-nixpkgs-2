From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsCross.wasi32.buildPackages.clang_12: wasm32-unknown-wasi-ld wrapper refers to non-existing file
Date: Wed, 19 May 2021 08:29:29 +0000
Message-ID: <123648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123648
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to get a clang that can compile to WebAssembly; somehow things have changed since 20.09, and I am trying to use the `pkgsCross` setup now.

But it seems that recent clang versions are incomplete, e.g. are missing the `ld` tools:
```
~/build/nixpkgs $ grep wasi-ld $(nix-build -A pkgsCross.wasi32.buildPackages.clang_12)/bin/wasm32-unknown-wasi-ld
    echo "extra flags before to /nix/store/942ll9kn89a2308n1fk5yfgy4hd5pk1x-wasm32-unknown-wasi-binutils-2.35.1/bin/wasm32-unknown-wasi-ld:" >&2
    echo "original flags to /nix/store/942ll9kn89a2308n1fk5yfgy4hd5pk1x-wasm32-unknown-wasi-binutils-2.35.1/bin/wasm32-unknown-wasi-ld:" >&2
    echo "extra flags after to /nix/store/942ll9kn89a2308n1fk5yfgy4hd5pk1x-wasm32-unknown-wasi-binutils-2.35.1/bin/wasm32-unknown-wasi-ld:" >&2
exec /nix/store/942ll9kn89a2308n1fk5yfgy4hd5pk1x-wasm32-unknown-wasi-binutils-2.35.1/bin/wasm32-unknown-wasi-ld \
~/build/nixpkgs $ ls  /nix/store/942ll9kn89a2308n1fk5yfgy4hd5pk1x-wasm32-unknown-wasi-binutils-2.35.1/bin
wasm32-unknown-wasi-addr2line  wasm32-unknown-wasi-c++filt  wasm32-unknown-wasi-nm       wasm32-unknown-wasi-ranlib   wasm32-unknown-wasi-strings
wasm32-unknown-wasi-ar         wasm32-unknown-wasi-elfedit  wasm32-unknown-wasi-objcopy  wasm32-unknown-wasi-readelf  wasm32-unknown-wasi-strip
wasm32-unknown-wasi-as         wasm32-unknown-wasi-gprof    wasm32-unknown-wasi-objdump  wasm32-unknown-wasi-size
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123648
