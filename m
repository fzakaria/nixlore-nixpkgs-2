From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rpm: 4.15.1 -> 4.16.1.2
Date: Fri, 18 Dec 2020 00:29:43 +0000
Message-ID: <107126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107126
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at http://rpm.org/timeline, 4.16.1.2 is the newest release.

With 4.16 the NDB backend was "promoted to stable", so I also enabled it in our builds.
NDB is included in the rpm codebase, so no additional dependencies for that . It just required a few small changes to compile on macOS.

sqlite will be the default for e.g. fedora 33 (https://fedoraproject.org/wiki/Changes/Sqlite_Rpmdb), so I also enable it as a backend. Without these two, the resulting binary won't be able to read the majority of rpm DBs in the near future, so it seems like a sane default.

Also, as you can see, enabling these two doesn't change the default backend when not specified otherwise. It's still bdb:

```
mseeger@mseeger-mbp nixpkgs % /nix/store/x0kafl4cqlng73v9px04y1x7dww52cqq-rpm-4.16.1.2/bin/rpm --eval '%_db_backend'
bdb
```

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107126
base-commit: e2a631ccfca4fc281b15ad4b3e32abbc92eb7092
