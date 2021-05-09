From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pdf2djvu: unbreak
Date: Sun, 09 May 2021 19:31:05 +0000
Message-ID: <122377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122377
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF: #122042

###### Motivation for this change

The released version requires "poppler-splash", but as of 20.12, that package is not part of poppler, it seems. The included patch is [already merged](https://github.com/jwilk/pdf2djvu/commit/2ec7eee57a47bbfd296badaa03dc20bf71b50201) to jwilk/pdf2jdvu:master, and simply changes the requirement to "poppler" only.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after): size: 461.11 MiB (vs 439.71 MiB from [last good build](https://hydra.nixos.org/build/133675840)) (output size is 392.13 KiB)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I also ran `make test` after hacking up the build env to be able to run it. I can add the relevant `checkInputs` to the build if you like; I'm not sure what the convention is there for smaller packages like this one.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122377
base-commit: d9e8a89085cf65c12448d7f82b63364042e60af3
