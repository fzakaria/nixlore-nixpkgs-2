From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Add kdeapps
Date: Fri, 18 Sep 2020 10:59:18 +0000
Message-ID: <98212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98212
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Continuing the process to make all applications in `applications/kde/srcs.nix`, I used the same technique as the previous PR:
 * one commit per lib/app
 * export user facing apps in `top-level/all-packages.nix`

A few notes:
 * I had to modify the `accounts-qt` package as the structure of the out was fooling cmake
 * I added signond as it contains the dbus information required for `kaccounts-integration` package, but didn't take care to enable a service for it
 * Dev apps (kdesdk, etc) are only in `kdeApplications` namespace

A few kde apps are still not packaged, three I didn't succeed yet (`cervisia`, `signon-kwallet-extension` and `artikulate`), `kopete` as it is obsolete upstream and all the telepathy stack

Maybe we should push this to staging ?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98212
base-commit: f284b44089bfd83bdba704789cb4ac457c374831
