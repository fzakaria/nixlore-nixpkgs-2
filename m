From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Sat, 16 Sep 2023 21:58:54 +0000
Message-ID: <255547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Refactors the `security.pam` module to assemble `/etc/pam.d` files from modular rule configuration. Rules can now be modified, added, toggled, and reordered.

## Problem statement

The existing module is inflexible and does not allow a user to reconfigure the PAM stack:

- Module arguments cannot be changed if there is not already a corresponding option.
- Rule `control` settings cannot be changed.
- Rules cannot be reordered.
- New rules can only be added at the beginning or end of the stack.

See [this Discourse thread](https://discourse.nixos.org/t/what-do-you-want-from-pam-security-pam-in-nixos/33265) for more discussion.

## Design

A rule set is defined for each `service` and `type` (`account`, `auth`, `password` or `session`). A rule set is now expressed as an attribute set of named rules:
```nix
{
  security.pam.services.su.rules.auth = {
    wheel = {
      enable = true;
      control = "required";
      modulePath = "pam_wheel.so";
      order = config.security.pam.services.su.rules.auth.unix.order - 10;
    };
  };
}
```
The rule name (attribute key) can be used to merge multiple configurations of the same rule (e.g. to override a built-in rule).

Rules have an `order` option which determines the order the rules are written to the PAM config files. Built-in rules are automatically assigned an `order` value based on their hard-coded position. Some kind of ordering mechanism is necessary because the rules are now configured in an attribute set.

The new config options are hidden and marked experimental so that maintainers may freely modify the option design or the ordering of rules.

## Example
```nix
{
  security.pam.services = let
    serviceCfg = service: {
      rules.auth = {
        unix = {
          control = lib.mkForce "requisite";
        };
        rssh = {
          order = config.security.pam.services.${service}.rules.auth.unix.order + 10;
          control = "sufficient";
          modulePath = "${pkgs.pam_rssh}/lib/libpam_rssh.so";
          settings.auth_key_file = "/etc/rssh/authorized_keys";
        };
      };
    };
  in lib.flip lib.genAttrs serviceCfg [
    "sudo"
    "su"
  ];
}
```
This example configures the PAM stack in ways not currently possible:

- The `pam_rssh` module is enabled and integrated into the existing service rules.
- The `pam_unix` rule is changed from `requires` to `requisite`.
- The `pam_rssh` rule is ordered after the `pam_unix` rule.
- The `pam_rssh` module is passed an additional `auth_key_file` argument.

Authentication section of the resulting `/etc/pam.d/sudo` file:
```
# Authentication management.
auth requisite pam_unix.so likeauth try_first_pass # 11600
auth sufficient /nix/store/cn5lccdcx38k81wjz42v63k8c82y2kkq-pam_rssh-1.1.0/lib/libpam_rssh.so auth_key_file=/etc/rssh/authorized_keys # 11610
auth required pam_deny.so # 12400
```
## Review notes

- Changes are best reviewed commit-by-commit.
- Many of the commits can be reproduced with regex substitution.
- None of the commits change the behavior of the resulting PAM rules.

## Related work

- https://github.com/NixOS/nixpkgs/issues/90640
- https://github.com/NixOS/nixpkgs/pull/105098
- https://github.com/NixOS/nixpkgs/pull/105319

Since previous attempts lost steam and were abandoned, I'm hoping we can merge this smaller rework and iterate on the module design in subsequent PRs.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] armv7l-linux (cross)
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
    - [x] `pam-file-contents`
    - [x] `pam-oath-login`
    - [x] `pam-u2f`
    - [x] `pam-ussh`
    - [x] `pam-zfs-key`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/255547
base-commit: aae49a5cc79bef00b503792e4e467e01970774aa
