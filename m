From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: postgresqlPackages.multicorn: init at 1.4.0
Date: Thu, 25 Jun 2020 18:58:35 +0000
Message-ID: <91510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91510
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
In the nixos test, `CREATE EXTENSION` works but not the 2 `CREATE SERVER`.

`CREATE EXTENSION` would fail if I didn't install multicorn at all
```
master: must succeed: sudo -u postgres psql -c 'CREATE EXTENSION multicorn;'
master # [   23.683311] sudo[816]:     root : TTY=hvc0 ; PWD=/tmp ; USER=postgres ; COMMAND=/run/current-system/sw/bin/psql -c CREATE EXTENSION multicorn;
master # [   23.689987] sudo[816]: pam_unix(sudo:session): session opened for user postgres by (uid=0)
master # [   23.861224] sudo[816]: pam_unix(sudo:session): session closed for user postgres
(0.24 seconds)
master: must succeed: cat /nix/store/prrbpdvqbbfqiw09rn3hazyvv0c4ca0q-postgresql-test | sudo -u postgres psql
master # [   23.897364] sudo[821]:     root : TTY=hvc0 ; PWD=/tmp ; USER=postgres ; COMMAND=/run/current-system/sw/bin/psql
master # [   23.904081] sudo[821]: pam_unix(sudo:session): session opened for user postgres by (uid=0)
master # [   23.976365] postgresql-start[823]: [823] ERROR:  Error in python: ImportError
master # [   23.978526] postgresql-startERROR:  Error in python: ImportError
master # DETAIL:  No module named multicorn
master # [823]: [823] DETAIL:
master # [   23.984437] postgresql-start[823]: [823] STATEMENT:  CREATE SERVER multicorn_imap FOREIGN DATA WRAPPER multicorn options (wrapper 'multicorn.imapfdw.ImapFdw');
master: output:
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91510
base-commit: 860ab67458a4403dc2faa169da51d5dc3911d83e
