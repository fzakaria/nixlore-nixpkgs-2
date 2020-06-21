From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] poetry: fix build and update from 1.0.5 -> 1.0.9
Date: Sun, 21 Jun 2020 11:39:38 +0000
Message-ID: <91222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91222
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Poetry failed to build.

- Downgrade `keyring`, could also be substituted by using a patch, since it's a multiline statement in pyproject.tml, if that is what you prefer.
  ```
   keyring = [
       { version = "^18.0.1", python = "~2.7 || ~3.4" },
       { version = "^20.0.1", python = "^3.5" }
   ]
   ```
- The clikit dependency now requires crashtest.
- I tried building crashtest from GitHub in pyproject format, but that failed somewhere in poetry, so it's falling back to an imports check now.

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

@jbaum98

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91222
base-commit: 7daa00707d30cc74d153c6a5134721be1955c1ca
