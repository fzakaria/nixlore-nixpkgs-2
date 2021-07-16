From: "brprice" <brprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-rebuild: print run-*-vm location with bootloader
Date: Fri, 16 Jul 2021 17:52:25 +0000
Message-ID: <130385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130385
X-GitHub-Login: brprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Previously when doing a `nixos-rebuild build-vm`we see a message saying how to run the VM, but with `nixos-rebuild build-vm-with-bootloader` we did not.

The status quo has an unfortunate effect with https://github.com/NixOS/nixpkgs/pull/126960 (with flakes, `nixos-rebuild` does not create `result` symlinks) not having landed on 21.05 yet (though it is in master) causing it to be really hard to find the build products!

###### Things done
We now show it in both cases, with a minor edit to `nixos-rebuild.sh`.

I have only tested a rebased onto 21.05 version, as the only way I could figure out how to do so with a flaked configuration.nix was to rebuild my system against the nixpkgs with the patch. Running a `nix shell .#nixos-rebuild -c nixos-rebuild build-vm-with-bootloader` brings up `error: 'flake' is not a recognised command`, presumably because it is running against a `nix` which does not have flakes enabled.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130385
base-commit: 6fb85f6a03626f946076050d918e4b47eb668c58
