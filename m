From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qt515 compatibility for qpdfview 0.4.18
Date: Thu, 25 Feb 2021 20:24:37 +0000
Message-ID: <114406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114406
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The release version of qpdfview 0.4.18 has fallen behind the current qt version 5.15 and still uses 5.14 (a version which has issues with theming), and thus integrates poorly into qt desktop environments (I use lxqt) as it cannot be themed. This PR simply ports the aforementioned patch to nix.

There already exists an upstream patch that makes it compatible with qt 5.15, see [here](https://bazaar.launchpad.net/~adamreichold/qpdfview/trunk/revision/2104), [here](https://build.opensuse.org/package/view_file/Publishing/qpdfview/qpdfview-qt5.15.patch?expand=0) and [here](https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/patches/qpdfview-qt515-compat.patch).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/114406
base-commit: 9f4049ec68a41b1700d70919bd68587e1a58c95b
