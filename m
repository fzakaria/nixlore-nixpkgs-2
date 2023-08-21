From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/kubernetes: freeform options
Date: Mon, 21 Aug 2023 12:46:04 +0000
Message-ID: <250538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250538
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## Description of changes

This PR removes 99% of all kubernetes module options in favor of the freeform syntax for configuring cli args for all the kubernetes components. Many of the options had default values which the `services.kubernetes.roles = [ ... ]` and _easyCerts_ auto-configuration and eventually the NixOS tests depended on. Now, the use of `services.kubernetes.roles` still sets some of these defaults, but it's done explicitly in `nixos/modules/services/cluster/kubernetes/default.nix`.

I wanted to change a lot more, but in the name of keeping this PR remotely reviewable, I'll stop here. First step is to get rid of many of the defaults and custom options which makes the module hard to maintain and offloading the choice of defaults to upstream. The "roles" smart-configuration might over time separate out into a nix-community repo or stay in-tree, but in either case it will be more distinctly separated - and perhaps more opinionated - than/from the raw configuration of base components. The in-tree NixOS tests still dogfood the "roles" feature.

### Subjective things up for discussion

- "roles" don't mkDefault settings, so users that benefit from partial auto-config will have to mkForce from now on. I personally think that's a good thing, because that will maybe cause/force more feedback/contribution to the module.

- "extraOpts" have died as well, so there's no way of appending verbatim command line args.

@saschagrunert @srhb I'd like to here your thoughts and possibly testing on this PR. I know that you might have some work to do to integrate this change (should it be merged) into your own configurations. Also, see my rel-note.

## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [X] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [X] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/250538
base-commit: c5d067d0f23a3412312f036a315bd3e2a8970e9b
