From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Mix release closure size
Date: Sun, 06 Jun 2021 00:57:11 +0000
Message-ID: <125885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125885
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

@dlesl started the work of removing the reference to erlang in rebarRelx resulting closure in https://github.com/NixOS/nixpkgs/pull/124779

This PR aims at starting the work for mix-release. @NobbZ you noticed in the initial PR that the resulting closure built by mix-release contained reference to erlang.
This PR does the following.
- Removing the setup hook from the generic builder of erlang. It seems it has no effect. Also from a reference found by @dlesl , it seems not needed https://erlang.org/doc/man/code.html
- Switches some dependencies from buildInputs to nativeBuildInputs. This is more a semantic difference, but just to make the intent clearer to future contributors.
- Remove reference to rebar into mix release. There is likely no need anymore for the old rebar.
- Remove the explicit reference of erlang into closure built by mix-release.

Please note however that the resulting closure built by mix-release still reference erlang somehow, even though I can't find any explicit reference by grepping. This is still a work in progress.

Since removing the erlang setup hook might be impactful, I'm curious to have people test this and give feedback

@NixOS/beam

@ydlr @petabyteboy @cw789 you might be interested in this as well.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125885
base-commit: 20b3d65d34eea0070c991ce169f06d600ec6e1fd
