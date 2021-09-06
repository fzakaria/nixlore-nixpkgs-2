From: "zhenyavinogradov" <zhenyavinogradov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using `overrideAttrs` in an overlay duplicates build flags
Date: Mon, 06 Sep 2021 14:04:03 +0000
Message-ID: <136903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136903
X-GitHub-Login: zhenyavinogradov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm comparing gcc from clean nixpkgs and gcc from nixpkgs with an overlay for `libmpc`:
```nix
let nixpkgs-src = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/b799f604381ac04d88b62ed33eb764fde5a83483.tar.gz";
in {
  gcc-clean = (import nixpkgs-src {}).gcc;
  gcc-overlay = (import nixpkgs-src {
    overlays = [(final: prev: {
      # call overrideAttrs but don't change anything
      libmpc = prev.libmpc.overrideAttrs (drv: {});
    })];
  }).gcc;
}
```

I'd expect the overlay to be a no-op, but `nix-instantiate -A gcc-clean -A gcc-overlay` says that derivations produced are different. And `nix-diff` shows that calling `overrideAttrs` produces a derivation where some build flags for `libmpc` are duplicated:
```
        • The environments do not match:
            cmakeFlags=''
            -DBUILD_SHARED_LIBS:BOOL=OFF -DBUILD_SHARED_LIBS:BOOL=OFF
        ''
            configureFlags=''
            --enable-static --disable-shared --enable-static --disable-shared
        ''
            mesonFlags=''
            -Ddefault_library=static -Ddefault_library=static
        ''
```

The flags evidently come from the [`makeStaticLibraries` function](https://github.com/NixOS/nixpkgs/blob/b799f604381ac04d88b62ed33eb764fde5a83483/pkgs/stdenv/adapters.nix#L79), and it seems like this behavior was introduced by https://github.com/NixOS/nixpkgs/pull/134463.

In my case I'm using an overlay from haskell.nix which adds some parameters for `libmpc` for windows builds (https://github.com/input-output-hk/haskell.nix/blob/ebadbf04a966820cd27a504a439370276539572e/overlays/windows.nix#L23), which causes a world rebuild even for non-windows builds. So I wonder if it's a regression in nixpkgs, or should the overlay in haskell.nix be defined in a different way.

cc @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136903
