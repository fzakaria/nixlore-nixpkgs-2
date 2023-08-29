From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Automatically updated nixos channel pins
Date: Tue, 29 Aug 2023 00:28:40 +0000
Message-ID: <252057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252057
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

> **Warning**
> A bit drafty, please only review the overall idea for now

This makes two changes:
- `lib.channel.latestKnownNixOSChannelInfo`: An attribute set containing information on the latest known successful NixOS channel (either `nixos-unstable` on `master` or `nixos-XX.YY` on `release-XX.YY`): 
  ```nix
  {
    rev = "a999c1cc0c9eb2095729d5aa03e0d8f7ed256780";
    sha256 = "178smvv8f8pashdjcr9bhmp0baji0lhfcxqy3cn7m19g8rgd6539";
  }
  ```
- A GitHub Actions workflow to keep this updated whenever the channel gets updated:
  - Pushes to the `nixos-unstable` branch (only done when the channel updates) will cause it to create a PR to update the pin on the `master` branch.
  - Simliarly, pushes to the `nixos-XX.YY` branches will cause it to create PR's to the `release-XX.YY` branches.
  
  These PR's will have to be reviewed and merged manually.

[Here's](https://github.com/tweag/nixpkgs/actions/runs/6006307372/job/16290613182) a successful run of the workflow in a fork which I simulated by pushing to the `nixos-unstable` branch, and it created [this PR](https://github.com/tweag/nixpkgs/pull/67).

## Motivation
For [RFC 140](https://github.com/NixOS/rfcs/pull/140) I would like to have the checking tool introduced in https://github.com/NixOS/nixpkgs/pull/250885 be run for every PR, to ensure the structure of `pkgs/by-name` stays correct. In order to make that possible, the tool will be always be pre-built on the `nixos-*` channels, allowing CI to run it without building anything. See [here](https://github.com/tweag/nixpkgs/tree/spp-1a/pkgs/test/nixpkgs-check-by-name#hydra-builds) for more context.

While CI _could_ just fetch from the unstable channel directly, this would make CI impure, giving potentially different results at different times for the same revision since the channel could be updated at any time.

By pinning the channel inside Nixpkgs itself, this isn't a problem anymore, because CI can use the Nixpkgs from the pinned version.

## Things done
- [x] Verified that the workflow runs successfully in a fork, including for release branches.
- [ ] Documentation

---
GitHub: https://github.com/NixOS/nixpkgs/pull/252057
base-commit: 0c88788db508c0dabf559d3f35c21dedc47c4570
