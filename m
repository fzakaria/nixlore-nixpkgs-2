From: "SebastienWae" <SebastienWae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs tree-sitter packages don't work
Date: Sat, 02 Jan 2021 16:57:38 +0000
Message-ID: <108089.c753499261@nixpkgs.nixlore.dev>
In-Reply-To: <108089@nixpkgs.nixlore.dev>
References: <108089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108089#issuecomment-753499261
X-GitHub-Login: SebastienWae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently using this, but it stills need some work. 
Languages grammar are downloaded instead of being built (each language should have it's own separate nix package), and I'm not happy about the `substituteInPlace` but if the grammar bins are in `site-lisp` directory `emacsWithPackages` will put them in the `load-path`.

```nix
inputs@{ ... }:
final: prev: {
  emacsPackagesFor = emacs: (prev.emacsPackagesFor emacs).overrideScope' (self: super: {
    tsc = prev.symlinkJoin {
      name = "tsc";
      paths = [
        super.tsc
        (prev.rustPlatform.buildRustPackage {
          pname = "tsc-dyn";
          version = "0.13.0";
          src = inputs.tsc-dyn;
          nativeBuildInputs = [ prev.clang ];
          configurePhase = ''
            export LIBCLANG_PATH="${prev.llvmPackages.libclang}/lib"
          '';
          postInstall = ''
            LIB=($out/lib/libtsc_dyn.*)
            TSC_PATH=$out/share/emacs/site-lisp/elpa/tsc-${super.tsc.version}
            install -d $TSC_PATH
            install -m444 $out/lib/libtsc_dyn.* $TSC_PATH/''${LIB/*libtsc_/tsc-}
            echo -n $version > $TSC_PATH/DYN-VERSION
            rm -r $out/lib
          '';
          cargoSha256 = "sha256-XO+djObxQCnAEgwBjAYnywWbYZ1i8fXgTfOTTUdTmac=";
        })
      ];
    };
    tree-sitter-langs = prev.symlinkJoin rec {
      name = "tree-sitter-langs";
      paths =
        let
          tree-sitter-grammars = prev.stdenv.mkDerivation rec {
            name = "tree-sitter-grammars";
            version = "0.9.0";
            src = prev.fetchzip {
              name = "tree-sitter-grammars-linux-${version}.tar.gz";
              url = "https://dl.bintray.com/ubolonton/emacs/${src.name}";
              sha256 = "sha256-tcqTfUfz/uifwsKkeL9nQ4WXgyid781SONHlguKmRC4=";
              stripRoot = false;
            };
            installPhase = ''
              install -d $out/langs/bin
              install -m444 * $out/langs/bin
              echo -n $version > $out/langs/bin/BUNDLE-VERSION
            '';
          };
        in
        [
          (super.tree-sitter-langs.overrideAttrs (oldAttrs: {
            postPatch = oldAttrs.postPatch or "" + ''
              substituteInPlace ./langs/tree-sitter-langs-build.el \
              --replace "tree-sitter-langs-grammar-dir tree-sitter-langs--dir"  "tree-sitter-langs-grammar-dir \"${tree-sitter-grammars}/langs\""
            '';
          }))
          tree-sitter-grammars
        ];
    };
  });
}
```
