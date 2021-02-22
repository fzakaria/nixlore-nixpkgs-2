From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Mon, 22 Feb 2021 11:25:41 +0000
Message-ID: <113994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The PR adds `calibre-web` package, which is a Web frontend for Calibre ebook management software.

There are two patches applied to `calibre-web` in order to make it more
NixOS friendly:

  - default-logger.patch switches default log output to /dev/stdout, as
    otherwise calibre-web tries to open a file relative to its location,
    which it can't do as the store is read-only. It's not possible to
    pass log file location via command line flags.

  - run-migrations.patch adds a cli flag that instructs calibre-web to
    run DB migrations and exit. As almost all config parameters are
    configured via UI in sqlite3 DB, this patch allows the DB to be
    pre-created so it can be updated by systemd pre-start script later.
    Thus, allowing calibre-web to be configured declaratively.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113994
base-commit: d3ebe834086aeef0d0978177ba6dfbd1e3b4c133
