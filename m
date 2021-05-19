From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Mark wayland broken on Darwin/Big Sur
Date: Wed, 19 May 2021 14:01:31 +0000
Message-ID: <123686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123686
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
ZHF: #122042, ping @NixOS/nixos-release-managers

As mentioned in the comment, it seems like in the work @thefloweringash & co did to get nixpkgs working on Big Sur means that apps that need GCC to build no longer work (like Wayland). Maybe there is a way to bring support back, but at least for now it's broken.

On a side note, is there a way to check if stdenv is using clang or gcc? maybe a better check would be to check for clang instead.

Also, it does seem like GCC does work on big sur now https://gcc.gnu.org/bugzilla/show_bug.cgi?id=97865 so maybe we can fix this.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123686
base-commit: dbfdb51933210910f3ce4bd6e3d75e83bc17458d
