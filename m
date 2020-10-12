From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.spyder_3: remove broken gui app
Date: Mon, 12 Oct 2020 22:54:00 +0000
Message-ID: <100366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100366
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, this continues from #100126.

##### Motivation for this change

A recent update to Qt broke the gui app. This library is only used for
cq-editor and still works fine for that purpose, so this patch just
trims the gui app stuff out of setup.py.

I've also added some pythonImportsChecks, they are the exact modules that cq-editor needs.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Result of `nixpkgs-review` [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- cq-editor
- python37Packages.spyder_3
- python38Packages.spyder_3

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100366
base-commit: 8cd159b86146b0f18ac43c078165de26d5135dd3
