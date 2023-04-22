From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.llvm-ffi: set LLVM
Date: Sat, 22 Apr 2023 01:09:28 +0000
Message-ID: <227424.c1518453926@nixpkgs.nixlore.dev>
In-Reply-To: <227424@nixpkgs.nixlore.dev>
References: <227424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227424#issuecomment-1518453926
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just managed to properly unmark llvm-ffi as broken.

In case anyone else wants to unmark a package as broken the steps are

1. update pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml to remove the fixed package
2. run `maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh` to update transitive-broken.yaml
3. run `maintainers/scripts/haskell/regenerate-hackage-packages.sh` to update hackage-packages.nix

The documented method in HACKING.md does not cover removing packages from broken.yaml
