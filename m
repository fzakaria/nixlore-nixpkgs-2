From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] erlangR22 and R23: upgrade wxGTK to 3.1
Date: Mon, 20 Jul 2020 09:52:03 +0000
Message-ID: <93522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93522
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Erlang fails to build since `gst-plugins-base` 0.10.36 is marked as broken. Erlang depends on `wxGTK` 3.0, which depends on the broken gst-plugins-base. Upgrading to wxGTK 3.1 solves this issue. wxWidgets 3.1 seems supported as it is mentioned a couple of times in the release notes of the [wxErlang](https://erlang.org/doc/apps/wx/notes.html) module.

Verified that it works by building `erlangR22` and running `erl -eval 'observer:start().'` which to my knowledge is an application that uses wxWidgets.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93522
base-commit: d0c12dc612bef680d129df40cbe7d80981a1e51c
