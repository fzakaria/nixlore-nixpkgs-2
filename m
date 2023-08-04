From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pytorch on darwin with GPU (MPS) support
Date: Fri, 04 Aug 2023 14:23:28 +0000
Message-ID: <243868.c1665698738@nixpkgs.nixlore.dev>
In-Reply-To: <243868@nixpkgs.nixlore.dev>
References: <243868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243868#issuecomment-1665698738
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can any of the aarch64-darwin folks help me build this locally via `nix develop`?

Currently builds fine with `nix build --offline` (so I don't think it's a substituter issue) and `nix shell`.

Steps I'm taking / have tried:

### Attempt 1

1. `nix develop .#python310Packages.pytorch`
2. `source $stdenv/setup`
3. `genericBuild`

It looks like `/usr/bin/xcrun` bleeds into the environment, sets `USE_MPS` to true, and it fails to find the relevant SDK libraries (fixing this would hopefully help me close this issue, but I'd like to at least get it to build first).

### Attempt 2

1. `nix develop -i .#python310Packages.pytorch --command bash --norc` [[link](https://discourse.nixos.org/t/nix-flake-the-development-enviornment-created-by-running-nix-develop-contains-usr-bin-in-path/13954/2?u=n8henrie)]
2. `source $stdenv/setup`
3. `genericBuild`

`USE_MPS` is set to false, but the build fails looking for `#include <google/protobuf/implicit_weak_message.h>`

After reading [this issue](https://github.com/NixOS/nix/issues/6202#issuecomment-1090498875), it looks like some of these are functions and some are variables, so I might need to e.g. `eval "${buildPhase}"` instead of just `buildPhase`.

### Attempt 3

1. `nix develop -i .#python310Packages.pytorch --command bash --norc`
2. `source $stdenv/setup`
3. `unpackPhase`
4. `eval $patchPhase`
5. `eval $preConfigurePhases`
6. `eval $configurePhase`
7. `cd source`
8. `eval $buildPhase`

Here it fails with the same errors about protobuf.

I think these are relevant convos (for my future reference):

- https://github.com/NixOS/nix/issues/6202
- https://discourse.nixos.org/t/using-nix-develop-to-debug-builds/26024/4
- https://discourse.nixos.org/t/differences-between-nix-build-and-development-shell/24060
- https://discourse.nixos.org/t/unable-to-build-package-in-nix-shell-or-nix-develop-but-nix-build-or-nix-build-works-fine/15500

Can anyone point out what I'm getting wrong here? `nix develop` *should* be able to build it if `nix build` can, right? TIA for any help for a noob.
