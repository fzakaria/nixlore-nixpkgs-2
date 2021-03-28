From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] quicklispPackages: update, sbcl: 2.0.8 -> 2.1.2, and related stuff
Date: Sun, 28 Mar 2021 16:22:41 +0000
Message-ID: <117892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117892
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

SBCL was frozen to an older version because of unclear status of some packages with 2.0.9, and everything was stale.

Now everything that has ever worked in Nixpkgs with SBCL works with the latest. Not yet dropping the older versions, but won't object to doing it now.

Cleaned up a bit the situation for other Common Lisp implementations. CCL now builds everything but StumpWM; `iterate` works with all Common Lisp implementations we have. Embarassingly, it was not true before. Improved internal tooling to handle implementation-specific dependencies and fixes.

Will self-merge after tests pass.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117892
base-commit: cf86741d99f60588773e188fe8d0550c7d9a5c20
