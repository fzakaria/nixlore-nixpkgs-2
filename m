From: "mpilgrem" <mpilgrem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_PATH not set after upgrade to 21.11 / 2.4 (single-user installation on ArchLinux)
Date: Wed, 07 Jun 2023 08:12:29 +0000
Message-ID: <149791.c1580168635@nixpkgs.nixlore.dev>
In-Reply-To: <149791@nixpkgs.nixlore.dev>
References: <149791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149791#issuecomment-1580168635
X-GitHub-Login: mpilgrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is causing a problem in Stack's Linux/x86_64 CI. Stack was setting up Nix (`nix-2.16.1`) with:
~~~bash
(for i in {1..5}; do bash <(curl -sSL https://nixos.org/nix/install) --no-daemon && exit 0; done; exit 1)
. ~/.nix-profile/etc/profile.d/nix.sh
nix-channel --add https://nixos.org/channels/nixos-23.05 nixpkgs
nix-channel --update
~~~

but that set up started to cause `stack build --nix-pure` to complain:
~~~text
        … <borked>
          at «none»:0: (source not available)
        … while calling the 'import' builtin
          at «string»:1:7:
             1| with (import <nixpkgs> {}); let inputs = [haskell.compiler.ghc927 git gcc gmp]; libPath = lib.makeLibraryPath inputs; stackExtraArgs = lib.concatMap (pkg: [ ''--extra-lib-dirs=${lib.getLib pkg}/lib''   ''--extra-include-dirs=${lib.getDev pkg}/include'' ]) inputs; in runCommand ''myEnv'' { buildInputs = lib.optional stdenv.isLinux glibcLocales ++ inputs; STACK_PLATFORM_VARIANT=''nix''; STACK_IN_NIX_SHELL=1; LD_LIBRARY_PATH = libPath;STACK_IN_NIX_EXTRA_ARGS = stackExtraArgs; LANG="en_US.UTF-8";} ""
              |       ^
        error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)
        at «none»:0: (source not available)
~~~

Manually adding `export NIX_PATH=${NIX_PATH:+$NIX_PATH:}$HOME/.nix-defexpr/channels` to the CI solves the Stack problem.

EDIT `stack build --nix-pure` ultimately calls `nix-shell --pure` and the current Nix [documentation](https://nixos.org/manual/nix/stable/command-ref/env-common.html) for `NIX_PATH` explains that the fall back to `$HOME/.nix-defexpr/channels` etc if `NIX_PATH` is not set at all only happens in 'impure and unrestricted evaluation mode'.
