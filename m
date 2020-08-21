From: "maxxk" <maxxk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.behave: 1.2.6 -> 1.2.7.dev1, python3Packages.cucumber-tag-expressions: init at 3.0.0
Date: Fri, 21 Aug 2020 17:10:11 +0000
Message-ID: <95914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95914
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`python3Packages.python-docx` is broken in current master because behave 1.2.6 doesn't work in Python 3.8. Updated version is published as GitHub tag "1.2.7.dev1". However, there is no information about future release: https://github.com/behave/behave/issues/855 .

This PR updates `behave` to version "1.2.7.dev1" and introduces its new dependency `cucumber-tag-expressions`.
Due to both `behave` and `cucumber-tag-expressions` dependency on `pytest-html` it is currently incompatible with Python 2.7, so I removed the compatibility code (patch and dependency) from `behave` package. If it is not desirable, I can rollback these changes, but recent version of `pytest-html` definitely is incompatible with Python 2.7.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/95914
base-commit: 57dbe336375bd09e4037a85d4bf28d5f03d1d894
