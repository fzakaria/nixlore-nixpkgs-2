From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] clementine: fetchpatch to fix execution on wayland; some cleanup
Date: Sun, 02 May 2021 11:08:32 +0000
Message-ID: <121493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121493
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
wanted to try out `clementine`, it segfaulted at startup

###### Things done
`nix-update clementine --version=unstable --commit`
`nixpkgs-fmt`
add some dependencies the config phase noted as not found ¯\\\_(ツ)\_/¯

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - `/nix/store/6py3kv649fdyx2i11qn6vj9pjf4xfq04-clementine-free-1.4.0rc1    915311856`
  - `/nix/store/yawqv0bl36q6scnn0sx23lxd6x2fvhhv-clementine-free-1.4.0rc1    915321680`
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121493
base-commit: c6715f2fb82f00b49c9382b68c4bef0f8e52b42b
