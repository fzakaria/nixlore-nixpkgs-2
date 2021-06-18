From: "mpashton" <mpashton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unison: build 2.51.3 with ocaml 4.12
Date: Fri, 18 Jun 2021 06:52:51 +0000
Message-ID: <127310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127310
X-GitHub-Login: mpashton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add patch which fixes builds with (at least) ocaml 4.12.0, and
remove build constraint for 4.09. Fixes interop with unison
built with ocaml 4.12.

###### Motivation for this change

unison in nixpkgs is currently built with ocaml 4.09, but when built against ocaml 4.09, unison is
not compatible with unisons built with ocaml 4.12. Unpatched unison 2.51.3 does not build
with ocaml 4.12, but there is a patch which allows unison 2.51.3 to be built with ocaml 4.12.
This PR applies that patch and also removes the ocaml 4.09 restriction. The resulting
unison has been tested successfully against unison 2.51.3 installed with Homebrew on MacOS 11
(the patch was found in [the Homebrew recipe](https://github.com/Homebrew/homebrew-core/blob/HEAD/Formula/unison.rb)).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127310
base-commit: eea216fede56d1410a9f416afd4829216d9bed9f
