From: "iagocq" <iagocq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] adguardhome: add support for platforms other than x86_64-linux
Date: Sat, 22 May 2021 13:12:43 +0000
Message-ID: <124026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124026
X-GitHub-Login: iagocq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

To fix #113900 and make adguardhome run on more than just x86_64-linux.

###### Things done

This downloads the correct binary from the AdGuardHome Github page depending on the host platform. An update.sh script was also added to update the derivation to newer versions with little effort, and also to add more host systems that have a binary release upstream but currently aren't listed here.

I tested the resulting binary on my desktop (x86_64-linux) and a Raspberry Pi 3B (aarch64-linux), both running NixOS. Both ran the binary through the nixos/adguardhome module fine.

While building from source would be ideal, there are many problems in doing that because of how the upstream project is organized (npm, yarn (frontend) and go (backend)). I could only figure out how to build the frontend correctly, but that required not using the makefile provided by the project.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124026
base-commit: a01a7b4792eab5bd05343053eb10d292e764bdf9
