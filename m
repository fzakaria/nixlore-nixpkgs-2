From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin stdenv's ld `-no_uuid` linker flag breaks normal symbolication for debugging + profiling
Date: Tue, 21 Jun 2022 17:00:48 +0000
Message-ID: <178366.c1162018868@nixpkgs.nixlore.dev>
In-Reply-To: <178366@nixpkgs.nixlore.dev>
References: <178366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178366#issuecomment-1162018868
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick update: I managed to work around this issue again in my current project, via two additional project-specific overrides:

```
          # rust from oxalica/rust-overlay adds stdenv.cc to propagatedBuildInputs
          # and depsHostHostPropagated; therefore, to ensure that the correct
          # cc is present in downstream consumers, we override stdenv + both these 
          # attrs.
          rust = with final; with pkgs;
            (rust-bin.selectLatestNightlyWith (toolchain: toolchain.minimal.override {
              extensions = [ "rustfmt" ];
              targets = [ "wasm32-unknown-unknown" ];
            })).overrideAttrs (old: {
              inherit stdenv;
              propagatedBuildInputs = [ stdenv.cc ];
              depsHostHostPropagated = [ stdenv.cc ];
            });

          # crane provides a buildPackage helper that calls stdenv.mkDerivation
          # which provides a default builder that sources a "setup" file defined
          # by the stdenv itself (passed as the environment variable "stdenv" that
          # in turn defines a defaultNativeBuildInputs variable that gets added to
          # PATH via the genericBuild initialization code. Therefore, we override
          # crane's stdenv to use our modified cc-wrapper.
          cranelib = crane.lib.${final.system}.overrideScope' (final: prev: {
            inherit stdenv;
          });
```

but getting all of this worked out was rather painful and involved both quite detailed `nix repl`, `nix show-derivation`, and `nix-tree`-style investigation as well as carefully reading/grepping some long chains of wrapper shell-scripts, e.g.: 

```
less /nix/store/pc3xjsnk3mpsfbiaqnda6di7mlgws9ly-clang-wrapper-11.1.0/bin/ld
less /nix/store/nrw3gmdqqnchxn6dk5hjz75fwm7h4y9n-cctools-binutils-darwin-wrapper-949.0.1/nix-support/add-flags.sh
less /nix/store/nrw3gmdqqnchxn6dk5hjz75fwm7h4y9n-cctools-binutils-darwin-wrapper-949.0.1/nix-support/libc-ldflags-before
```

and lots of experimentation.
