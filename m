From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cctools ld segfaults when linking haskellPackages.Agda (2.6.2 only?)
Date: Tue, 23 Apr 2024 19:58:45 +0000
Message-ID: <149692.c2073338837@nixpkgs.nixlore.dev>
In-Reply-To: <149692@nixpkgs.nixlore.dev>
References: <149692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149692#issuecomment-2073338837
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had this same error message on an executable on a M1 with ghc 9.4.8 and package set from recent nixpkgs.

Both `-fwhole-archive-hs-libs` and `-dynamic` make `nix-shell --run "cabal run"` work, but if `-dynamic` is present then running the executable coming out of the nix-build fails with an rpath error when searching for the package's library
```
dyld[23803]: Library not loaded: @rpath/libHS<package>-0.1-<fingerprint-thing>-ghc9.4.8.dylib
  Referenced from: <some-uuid-thing> /nix/store/<hash>-<package>-0.1/bin/<executable>
  Reason: tried: <lotsa places including mostly variations of /nix/store/very-big-hash-some-dependency>
```
Poking around with `otool -h` I see the executable coming directly from `cabal run` has a
```
Load command 24
          cmd LC_RPATH
      cmdsize 128
         path <project-path>/dist-newstyle/<blabla>/build
```
and indeed that build directory contain a `libHS<package>-0.1-inplace-ghc9.4.8.dylib` (no fingerprint) which matches what I see in `otool -L`.

As for the `nix-build` executable, `otool -l` shows a `@rpath/` entry where the .dylib name contains a fingerprint but not only am I short one `cmd LC_RPATH` for an external dependency (which I just noticed is not actually being used), but the one for the library is pointing to `path /private/tmp/nix-build-<package>-0.1.drv-0/<executable>dist/build`.

It seems like there's two bugs here, where both flags workaround the first bug that @cidkidnix has a patch for above, but avoiding with `dynamic` triggers a separate bug where the rpath is pointing at an ephemeral build directory?
