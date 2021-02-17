From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] logrotate: minor cleanup
Date: Wed, 17 Feb 2021 13:20:03 +0000
Message-ID: <113400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113400
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Minor cleanup.

Quick snippet of build log to confirm this change should be working fine:
```
configure: creating ./config.status
config.status: creating Makefile
config.status: creating test/Makefile
config.status: creating logrotate.8
config.status: creating logrotate.spec
config.status: creating config.h
config.status: executing depfiles commands

  logrotate source

  SELinux support:        no
  ACL support:            no
  default mail command:   /nix/store/xcw8ippwdkg8pgqkp5m28gv99xdbar76-mailutils-3.12/bin/mail
  compress command:       /nix/store/v9095vj6ch6vcj86s48fp8v68ql09k6q-gzip-1.10/bin/gzip
  uncompress command:     /nix/store/v9095vj6ch6vcj86s48fp8v68ql09k6q-gzip-1.10/bin/gunzip
  compress extension:     .gz
  statefile path:         /var/lib/logrotate.status
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

ping @jslight90

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113400
base-commit: bc3adcc21fab63bc05e14ee1c34a15c8e511a128
