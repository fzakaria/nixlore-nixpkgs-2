From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] greg: add setuptools to propagatedBuildInputs
Date: Thu, 25 Jun 2020 21:05:17 +0000
Message-ID: <91512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91512
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/NixOS/nixpkgs/issues/84353#issuecomment-610750469
@petersjt014 I don't use greg just added missing dependency, could you test that it works as expected?
```
❯ nix-shell -p greg --run 'greg --version'
Traceback (most recent call last):
  File "/nix/store/s7nib0jpr3xnqv57a8322r1fnmhn5a92-greg-0.4.7/bin/.greg-wrapped", line 6, in <module>
    from greg.parser import main
  File "/nix/store/s7nib0jpr3xnqv57a8322r1fnmhn5a92-greg-0.4.7/lib/python3.8/site-packages/greg/parser.py", line 22, in <module>
    import greg.commands as commands
  File "/nix/store/s7nib0jpr3xnqv57a8322r1fnmhn5a92-greg-0.4.7/lib/python3.8/site-packages/greg/commands.py", line 24, in <module>
    import greg.classes as c
  File "/nix/store/s7nib0jpr3xnqv57a8322r1fnmhn5a92-greg-0.4.7/lib/python3.8/site-packages/greg/classes.py", line 32, in <module>
    from pkg_resources import resource_filename
ModuleNotFoundError: No module named 'pkg_resources'
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91512
base-commit: 3eb4864c8b7c51f050c41fd4fad4a5fb112f6bd1
