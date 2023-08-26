From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-{comp,panel,applets}: init
Date: Sat, 26 Aug 2023 10:50:23 +0000
Message-ID: <251365.c1694256240@nixpkgs.nixlore.dev>
In-Reply-To: <251365@nixpkgs.nixlore.dev>
References: <251365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251365#issuecomment-1694256240
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: `cosmic-comp` builds with `crate2nix`!

If you want to use `nix` to hack on `cosmic-comp`, this is the way to go.  Incremental+distributed builds without "build pollution" strewn all around your `$HOME` directory.

You need the very latest `crate2nix` plus:

- https://github.com/kolloch/crate2nix/pull/288/
- https://github.com/NixOS/nixpkgs/pull/251534

`git clone` upstream's source and run `crate2nix generate` to get `Cargo.nix` and `crate-hashes.json`.  Here are mine (yours should be identical).

- [Cargo.nix.gz](https://github.com/NixOS/nixpkgs/files/12445172/Cargo.nix.gz)
- [crate-hashes.json.gz](https://github.com/NixOS/nixpkgs/files/12445173/crate-hashes.json.gz)

Keep those two files, discard the rest of the upstream source. These two files are what would go into a PR if we allowed it.  Then `nix-build` the file below, passing `--arg pkgs 'import <nixpkgs>'` or similar.
```
{ pkgs }:
(import ./Cargo.nix { inherit pkgs; })
.rootCrate
.build
.overrideAttrs {
  buildInputs = with pkgs; [
    libinput
    mesa
    libxkbcommon
  ];
}
```
This just gets it built (without using `cargo`).  For a nice finished package you still want the `installPhase`, `meta`, and other trimmings found in this PR.

The big wins with `crate2nix` are:

- You can use overrides!  Deep down in the dependency tree too!
- Incremental builds, at crate granularity.  Great for hacking.  Build in `/nix/store` as fast and as incrementally as `cargo` does in `$HOME`.
- Distributed builds: each crate is a derivation, they build in parallel on different machines.  This lets you build *much faster* than `cargo` does if you have more than one builder.
