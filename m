From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixpkgs-basic-release-checks: recurse into package sets
Date: Wed, 26 Jan 2022 16:02:46 +0000
Message-ID: <156870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156870
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR does the following:

- use `pkgs/top-level/packages-config.nix` in `nixpkgs-basic-release-checks` in order to check evaluation of packages in package sets like `haskellPackages`. The point of this (apart from just catching more eval failures) is that `packages-config.nix` is also used in `nixos-search` (https://search.nixos.org) to list packages, and if there are any evaluation errors then the import would fail. This hasn't been a problem since now because we haven't actually needed to evaluate packages, but this will change in the future when we also [index package outputs](https://github.com/NixOS/nixos-search/pull/419) since that requires evaluation. Also see https://github.com/NixOS/nix/pull/5922#issuecomment-1021211734 for more context
- consequently, fix evaluation errors in those package sets. This was easier than I thought and was a matter of removing a few references to aliases in `haskellPackages.hs-mesos` and in `rPackages`
- back in `nixpkgs-basic-release-checks`, fix an issue introduced 2 days ago by https://github.com/NixOS/nixpkgs/pull/156587 where the warnings will not be printed if the first `nix-env` errors. Also do some cleaning up by moving common flags into an array and removing `--system-filter \*` which has been the default [for a while](https://github.com/NixOS/nix/blame/1fe3bfdeaf7c57e9f7044a22edfbdf6fb9629e9d/src/nix-env/nix-env.cc#L1375).

Note that an obvious consequence is that the checks should take a bit longer (and more memory) to run. @edolstra do you remember why the variant with `nix-env --meta --xml` was/is needed (introduced, or rather not removed, in https://github.com/NixOS/nixpkgs/commit/1ba5ef6b6a052dd83d4b1666f424b134810a42e3)? Removing it would save some time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/156870
base-commit: ddc9429113ccdd8a6388ebecdcc592bc3e274783
