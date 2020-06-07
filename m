From: "heinic" <heinic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/krb5: allow lists in configuration
Date: Sun, 07 Jun 2020 15:51:57 +0000
Message-ID: <89748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89748
X-GitHub-Login: heinic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix #89626

Kerberos allows multiple values for `kdc` to be specified, this should be possible by passing a list to `config.krb5.realms.<realm>.kdc`. In general, when specifying a list, it should  end up as multiple lines of `<attrName> = <list item>` in `krb5.conf`.

Although there has been code to accept lists, evaluating would lead to _attrs_ to be passed to `concatMapStringsSep` instead of a _list_ as the last parameter, causing the evaluation to fail. Because of this, removing it is not a breaking change.
https://github.com/NixOS/nixpkgs/blob/adc908a87371e9567950afb0ea55b929b870823c/nixos/modules/config/krb5/default.nix#L52-L53

###### Things done

Simplified indentation generation, allowing `mkRelation` to be more easily reused by `mkVal` (and vice versa). Added list handling to `mkRelation` and removed list handling from `mkVal`.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
  There is no documentation beside the examples, changing the relevant example would be an option.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89748
base-commit: ca39097da8feaa62f89a8eb04be92d141ee07ec9
