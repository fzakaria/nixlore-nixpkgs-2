From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: use named ref
Date: Mon, 19 Jul 2021 02:35:05 +0000
Message-ID: <130591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130591
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Instead of using an intermediary variable, use a named reference.
the named reference feature was introduced in bash 4.3 and is exactly the use case.
IMO it is an improvement, however I want to check if others feel that way toward using a named reference (there are other places where this can be used).

I had a PR previously to enable some stdenv "improvements" that actually broke the build (https://github.com/NixOS/nixpkgs/pull/127736)
The idea is to try to break that PR logically into commits so things can be easily accepted or rejected.
Some of the changes will be related to enabling another shell, some of the changes will be things that I think should be improvements.

I will try to mark each PR as "Can be controversial" vs "I think this is OK". The current PR IMO is "I think this is OK"

I will cc people that I think would be interested in this PR and just add in the comments the other PRs that are related.

@aszlig @matthewbauer
If you know of somebody else that could be interested, I would be happy to know.

Please note I'm only using master as a faster way to get some evaluations. My plan is to first break down the previous big PR into separate smaller ones. Then separately build on my machine the ones that don't fail the CI. Then ask someone from the hydra team to test them. (as the previous one broke quite some stuff and caused pain).

I also have some questions if anybody knows the answer.
- Why are we not using bash 5 ? Is it because it's just a matter of making the PR to upgrade, or is there another reason?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130591
base-commit: d52d86a965142a35d31520da5b62216abc118958
