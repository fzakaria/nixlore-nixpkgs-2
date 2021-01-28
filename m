From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ttyd: 1.6.1 -> 1.6.3, generate blob from source
Date: Thu, 28 Jan 2021 02:34:54 +0000
Message-ID: <110978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110978
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The first commit in this pull request is a very ordinary version bump (1.6.1 to 1.6.3).

In the second, we fix a long-time issue with our ttyd package: The file `src/html.h` in the ttyd repository is generated from other source files in the `html/` subdirectory. Previously, we just used the pre-built file. With this pull request, we are generating it on our own.

I believe this to be in the Nix spirit, please correct me if I'm wrong. It also has the practical benefit that overriding this package is now easier -- before, any changes to the `html/` subdirectory wouldn't have any effect.

In order to avoid checking in a 300+ KiB `yarn.nix` file into nixpkgs (automatically generated from `yarn.lock`), this pull requests generates it on the fly. Please indicate whether this is weird, if so I'll just check in the generated `yarn.nix` as a static file.

The current maintainer @thoughtpolice shouldn't have to bear the work of maintaining my addition. Hence I'm adding myself as maintainer. :-)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110978
base-commit: 85e8220aa70ba637853cb31232a4c12c96760839
