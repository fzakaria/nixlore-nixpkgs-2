From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.llvm-ffi: set LLVM
Date: Sat, 22 Apr 2023 10:29:50 +0000
Message-ID: <227424.c1518592189@nixpkgs.nixlore.dev>
In-Reply-To: <227424@nixpkgs.nixlore.dev>
References: <227424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227424#issuecomment-1518592189
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MaxHearnden that’s actually not quite right.

Running `regenerate-transitive-broken-packages.sh` does not look into the `broken.yaml` at all but uses the generated `hackage-packages.nix` file. Thus, if you only change `broken.yaml` and then run `regenerate-transitive-….sh`, the changes to `broken.yaml` won’t be reflected.

Also, the `transitive-broken.yaml` only affects whether we build packages on hydra, not if they are marked broken, so in general it’s not very urgent to update it, and we always do it before merging `haskell-updates` into `master`. So we generally don’t expect people to run it in their PRs, but it’s nice if you do.

So the correct steps are:

1.  update `pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml` to remove the fixed package.
2. Run `maintainers/scripts/haskell/regenerate-hackage-packages.sh` to update `hackage-packages.nix`.

and then optionally if you want to go the extra mile and see the effect for all dependencies on hydra as soon as possible:

3. run `maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh` to update transitive-broken.yaml
4. run `maintainers/scripts/haskell/regenerate-hackage-packages.sh` again.
