From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack do not create new project
Date: Sun, 29 Aug 2021 13:57:19 +0000
Message-ID: <136036.c907795923@nixpkgs.nixlore.dev>
In-Reply-To: <136036@nixpkgs.nixlore.dev>
References: <136036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136036#issuecomment-907795923
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you can see, the problem is that the Stackage resolver you are using (LTS-18.7) wants GHC-8.10.7, but the Nixpkgs you are using only has GHC-8.10.4.

The solution is to either pick an older LTS-18 that uses GHC-8.10.4, or pick a newer Nixpkgs that has GHC-8.10.7.

Alternatively, you could use LTS-18.7 but force it to use GHC-8.10.4.

-----------------------------------

Here's an example of using LTS-18.7 and forcing it to use GHC-8.10.4:
```console
$ mkdir testtest
$ cd testtest
$ stack new testtest --bare --nix
...
```
From here, I add this to end of the generated `stack.yaml` file:
```yaml
# Force stack to just use whatever version of GHC you have, even if it is too old  or too new.
skip-ghc-check: true

nix:
  enable: true
  shell-file: stack-shell.nix
```
I also add a `stack-shell.nix` file:
```nix
{}:

let
  nixpkgs-src = builtins.fetchTarball {
    # nixpkgs master as of 2021-07-17.  This could be changed if you wanted older or newer versions of GHC.
    url = "https://github.com/NixOS/nixpkgs/archive/c6c4a3d45ab200f17805d2d86a1ff1cc7ca2b186.tar.gz";
    sha256 = "1f6q98vx3sqxcn6qp5vpy00223r9hy93w9pxq65h9gdwzy3w4qxv";
  };
in

with import nixpkgs-src {};

haskell.lib.buildStackProject {
  ghc = haskell.compiler.ghc8104;
  name = "testtest-stack-shell";
  buildInputs = [];
}
```
With this in place, you should be able to build the project with `stack build`.

The Nix-related options for `stack` are documented in https://docs.haskellstack.org/en/stable/nix_integration/.

As an aside, `stack` runs `nix-shell` under the hood.  You can see exactly how `stack` is calling `nix-shell`:
```console
$ stack --verbose build
...
[debug] Run process: /home/illabout/.nix-profile/bin/nix-shell --pure /home/illabout/temp/testtest/stack-shell.nix \
    --arg ghc "with (import <nixpkgs> {}); haskell.compiler.ghc8106" \
    --argstr ghcVersion ghc8106 \
    --run "'/home/illabout/.local/bin/stack' $STACK_IN_NIX_EXTRA_ARGS '--internal-re-exec-version=2.7.1' '--verbose' 'build'"
...
```
Although keep in mind that in general you want to make sure to use the recommended version of GHC for the Stackage resolver you are using.
