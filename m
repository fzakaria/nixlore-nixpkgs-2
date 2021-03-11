From: "fatho" <fatho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dunst: fix 1.6.1 src and build
Date: Thu, 11 Mar 2021 23:08:13 +0000
Message-ID: <116002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116002
X-GitHub-Login: fatho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The previous bump to version 1.6.1](https://github.com/NixOS/nixpkgs/pull/114327/files) left the sha256 of the src attribute
unchanged, and as a consequence, it still built the old version.
But since the make config injected the version number, the binary still
self-reported as 1.6.1, even though it was built from 1.5.0.

I found this because I tried for an hour to get the new progress bar feature to work without success, now I know why.

As a drive-by, I also removed the `dunstify` option, as it was no longer effective because make install now always includes it, as remarked in https://github.com/NixOS/nixpkgs/pull/93731#issuecomment-663864072.

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116002
base-commit: 34cf38fca446c67002bcdb72444ebfc4afee5526
