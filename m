From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [20.03] graylog: 3.3.2 -> 3.3.3
Date: Fri, 31 Jul 2020 08:55:48 +0000
Message-ID: <94309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94309
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #94253 due to security fixes.

When all the following conditions are met this change might break an existing setup:
* Graylog LDAP authentication is used
* LDAP communication is SSL/TLS secured
* `Allow self-signed certificates` is *not enabled* (this toggle had no effect before and self-signed certs were *always* accepted)
* The used certificate can not be validated with the information available from the local keystore

Graylog release info notes:
> To avoid this, please ensure that all certificates used are valid, their common name matches the host part of your configured LDAP server and your local keystore contains all CA/intermediate certs required for validation.

How to deal with this issue was discussed between @Ma27 and me.
We decided to backport this to 20.03 due to the very specific circumstances required to run into this issue, the fact that upstream is aware of the breaking change in a patch release and the infeasibility of creating a robust check for this

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94309
base-commit: 38516a273cd801fc151f6c3a1ed5e95124f492f6
