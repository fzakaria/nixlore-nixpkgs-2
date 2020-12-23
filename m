From: "nima2007" <nima2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zchunk: 1.1.6-> 1.1.8 & Add darwin support
Date: Wed, 23 Dec 2020 06:03:02 +0000
Message-ID: <107443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107443
X-GitHub-Login: nima2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Zchunk previously did not compile on macOS, so it had to be disabled in librepo for macOS (#107104).
With this change, Zchunk will compile on macOS and we will be able to enable Zchunk for librepo.

###### Things done
-Updated version and hash from 1.1.6 to 1.1.8
-Added a patch to use the macOS location of endian if compiling on macOS
-Added argp-standalone as a build input for macOS
-Added a patch to find the arg library if compiling on macOS

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS **via nix-review bc I didn't know how to do it any other way**
   - [X] macOS **On macOS Catalina and Big Sur via nix-build & nix-review. https://pastebin.com/tjxtikkn**
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)) **Did not find any related tests**
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` **Ran nixpkgs-review pr successfully but I didn't use that exact command**
- [X] Tested execution of all binary files (usually in `./result/bin/`) **https://pastebin.com/RDQwfGFV**
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date **No documentation**
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md). **Squashed to a single commit following commit message format**

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107443
base-commit: 2b556ea6712cd4fa76a433093df0cb375a267e3d
