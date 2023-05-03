From: "nifoc" <nifoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovim-nightly (darwin)
Date: Wed, 03 May 2023 12:14:43 +0000
Message-ID: <229275.c1532921108@nixpkgs.nixlore.dev>
In-Reply-To: <229275@nixpkgs.nixlore.dev>
References: <229275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229275#issuecomment-1532921108
X-GitHub-Login: nifoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have time to make it nicer right now, but maybe someone wants to pick this up.

Since this was mostly trial and error, I added things to the `flake.nix` from `neovim` directly. The following changes make the current neovim `master` branch compile and run on macOS:

```
neovim =
  let
    liblpeg = final.stdenv.mkDerivation {
      pname = "liblpeg";
      inherit (final.luajitPackages.lpeg) version meta src;

      buildInputs = [ final.luajit ];

      buildPhase = ''
        sed -i makefile -e "s/CC = gcc/CC = clang/"
        sed -i makefile -e "s/-bundle/-dynamiclib/"

        make macosx
      '';

      installPhase = ''
        mkdir -p $out/lib
        mv lpeg.so $out/lib/lpeg.dylib
      '';

      nativeBuildInputs = [ final.fixDarwinDylibNames ];
    };
  in
  final.neovim-unwrapped.overrideAttrs (oa: rec {
    version = self.shortRev or "dirty";
    src = ../.;
    preConfigure = ''
      sed -i cmake.config/versiondef.h.in -e 's/@NVIM_VERSION_PRERELEASE@/-dev-${version}/'
    '';
    nativeBuildInputs = oa.nativeBuildInputs ++ [
      liblpeg
      final.libiconv
    ];
  });
```

Current issues:

* Absolutely ugly hack
* Only works on macOS
* Only works with `luajit`
* ???

Turning this into a proper lib (like `libluv`) and treating it just like `libluv` would probably be the best solution.
