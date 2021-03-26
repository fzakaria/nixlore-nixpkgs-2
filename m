From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libmspack: 0.7.1alpha -> 0.10.1alpha
Date: Fri, 26 Mar 2021 12:12:07 +0000
Message-ID: <117687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117687
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes CVE-2019-1010305, CVE-2018-18586, CVE-2018-18585 and CVE-2018-18584.

https://www.cabextract.org.uk/libmspack/#vulns

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

The failures of the execution of `nixpkgs-review` for the `evolution*` packages are caused by an OOM issue on my builder. I did not attempt to build them again due to the time the builds take.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- evolution-ews
- evolutionWithPlugins

  11 packages built:

- clamav
- libmspack
- libreoffice (libreoffice-still)
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt
- libreoffice-still-unwrapped
- odpdown
- open-vm-tools
- open-vm-tools-headless
- unoconv

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117687
base-commit: 42610bff64e8189406522bcc685b0efa92cd8ae1
