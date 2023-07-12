From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: krb5: Configuration silently gets ignored when set by multiple modules
Date: Wed, 12 Jul 2023 12:37:34 +0000
Message-ID: <243068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243068
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The krb5 module's options silently discards configuration coming from anything but the first module it gets set in.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Evaluate a NixOS configuration that sets krb5 configuration in multiple modules:
```
% nix repl nixpkgs/master
Welcome to Nix 2.16.1. Type :? for help.

Loading installable 'flake:nixpkgs/master#'...
Added 5 variables.
nix-repl> :p {
            inherit ((lib.nixosSystem {
              system = "aarch64-linux";
              modules = [
                {
                  krb5.libdefaults.a = 1;
                  krb5.realms.TEST.a = "1";
                }
                {
                  krb5.libdefaults.a = 2;
                  krb5.realms.TEST.b = "2";
                }
              ];
            }).config.krb5) realms libdefaults;
          }
{ libdefaults = { a = 1; }; realms = { TEST = { a = "1"; }; }; }
```

### Expected behavior
- The conflicting settings for krb5.libdefaults.a should throw an error
- krb5.realms.TEST should be `{ a = "1"; b = "2"; }`

### Notify maintainers

@eqyiel

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.36, NixOS, 23.11 (Tapir), 23.11.20230708.1cfa64e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243068
