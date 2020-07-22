From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] arcanist: 20200127 -> 20200711
Date: Wed, 22 Jul 2020 22:06:00 +0000
Message-ID: <93678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93678
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Motivation for this change

Note that this arcanist bump introduces some breaking changes to the
tool interface. `arcanist` hasn’t been updated for quite a while now, though,
to the point where some documentation is no longer applicable to the old
version, leading to confused users and broken workflows.

I verified that the following commands work (provided git is already in the environment):
```bash
arc help
arc branches
arc work
arc todo # changes state in phabricator
arc get-config
arc which
arc tasks
arc look
arc patch
```
I also found that the following commands _fail_ to work:
```bash
arc version # installation is not a git repo
arc anoid   # easter egg, requires python3, not worth the closure size bump 
arc browse # unable to find a browser command to run.
```
r? @thoughtpolice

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93678
base-commit: 1506ebb148b3c39bace1f664c305e0b41db63280
