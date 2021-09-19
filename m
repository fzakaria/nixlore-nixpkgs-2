From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sun, 19 Sep 2021 11:42:09 +0000
Message-ID: <130441.c922459988@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-922459988
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That does not seem to work, I still get the linker error after building Cabal.

Indeed:

```diff
--- a/pkgs/development/compilers/ghc/8.10.2-binary.nix
+++ b/pkgs/development/compilers/ghc/8.10.2-binary.nix
@@ -154,7 +154,7 @@ stdenv.mkDerivation rec {
     # (Note that for packaging the `-binary` compiler, nixpkgs does not care
     # about whether or not `gmp` is used; this comment is just here to explain
     # why the `gmp` dependency exists despite what the release page says.)
-    ++ lib.optionals stdenv.hostPlatform.isMusl [ gmp ]; # musl bindist needs this
+    ++ lib.optionals stdenv.hostPlatform.isMusl [ gmp.out ]; # musl bindist needs this
```

Reading:

* [20.1. The buildInputs Attribute](https://nixos.org/guides/nix-pills/basic-dependencies-and-hooks.html#idm140737319512032)
* [20.2. The propagatedBuildInputs Attribute](https://nixos.org/guides/nix-pills/basic-dependencies-and-hooks.html#idm140737319497040)

It looks like `propagatedBuildInputs` won't help us much, as it is mainly concerned with `PATH`.

Maybe there's other things it can help with -- happy for any pointers!

So far I've tested what happens when i remove it completely:

```diff
-    ++ lib.optionals stdenv.hostPlatform.isMusl [ gmp ]; # musl bindist needs this
```

First, `pkgsMusl.haskell.compiler.ghc8102Binary` fails the build in its [`installCheckPhase`](https://github.com/NixOS/nixpkgs/blob/28f28c295878885f2980651d6f5391d04fcbecba/pkgs/development/compilers/ghc/8.10.2-binary.nix#L349) that tries to compile a Hello-World:

```
running install tests
[1 of 1] Compiling Main             ( main.hs, main.o, main.dyn_o )
Linking main ...
/nix/store/8i49006sm0m9d0kri4i4hg7yndn1646b-binutils-2.35.1/bin/ld: cannot find -lgmp
collect2: error: ld returned 1 exit status
`cc' failed in phase `Linker'. (Exit code: 1)
builder for '/nix/store/73z0l0x6fjv783lnmfbsn26xpd9d1mg8-ghc-8.10.2-binary.drv' failed with exit code 1
```

When I put it into `buildInputs` instead of `propagatedBuildInputs`:

```diff
-    ++ lib.optionals stdenv.hostPlatform.isMusl [ gmp ]; # musl bindist needs this
+    ;
+  buildInputs = [ gmp ];
```

then `pkgsMusl.haskell.compiler.ghc8102Binary` and its `installCheckPhase` build fine, but everything compiled with it fails to compile `Setup.hs -> ./Setup`:

```
# NIX_PATH=nixpkgs=. nix-build --no-out-link -A pkgsMusl.haskell.compiler.ghc8104      
these derivations will be built:
  /nix/store/6wfb45rx523w6d4jpvbc1ddmiwfg2rmj-ghc-8.10.2-binary.drv
  /nix/store/33ymd3y2104lca5gpb19fvkgji4pk5h6-happy-1.20.0.drv
  /nix/store/5c8xax4dvf731f3y11xggl82651fih20-hscolour-1.24.4.drv
  /nix/store/ab1cmk4pf2w18zzj7ywsf90ag5zk54yv-hscolour-1.24.4.drv
  /nix/store/wkrbajj3p6bi93fmn24v5k84h7va07im-alex-3.2.6.drv
  /nix/store/29x5r64p2q679nxrafin9h6p6nlxyp1q-ghc-8.10.4.drv
...
compileBuildpDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j16 +RTS -A64M -RTS -threaded -rtsopts
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
Linking Setup ...
/nix/store/8i49006sm0m9d0kri4i4hg7yndn1646b-binutils-2.35.1/bin/ld: cannot find -lgmp
/nix/store/8i49006sm0m9d0kri4i4hg7yndn1646b-binutils-2.35.1/bin/ld: cannot find -lgmp
collect2: error: ld returned 1 exit status
`cc' failed in phase `Linker'. (Exit code: 1)
collect2: error: ld returned 1 exit status
`cc' failed in phase `Linker'. (Exit code: 1)
builder for '/nix/store/33ymd3y2104lca5gpb19fvkgji4pk5h6-happy-1.20.0.drv' failed with exit code 1
```

So `propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isMusl [ gmp ];` does help for those, but:

* It's unclear to me why they help here (via what mechanism).
* It's unclear to me why that mechanism doesn't also help for the compiling-GHC problem in this ticket.
