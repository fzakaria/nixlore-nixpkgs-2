From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vault no longer installs on darwin since 08ab2d3c2abd67b48d3f81f6d77e2fc240b0b4eb
Date: Tue, 06 Jul 2021 14:50:03 +0000
Message-ID: <129443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129443
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After 08ab2d3c2abd, (#128516) vault will not install on Mac OS.  The backport PR likely also breaks Mac OS.

**To Reproduce**

Build any config including vault on Mac OS.

**Expected behavior**

vault is usable.

**Screenshots**

```
jfelice@C02CW0J5ML87 dotfiles (develop)
$ darwin-rebuild build --flake ./
warning: Git tree '/Users/jfelice/src/dotfiles' is dirty
building the system configuration...
warning: Git tree '/Users/jfelice/src/dotfiles' is dirty
error: Package ‘glibc-2.32-48’ in /nix/store/3xf8klp0rmn6iag9agsfwmzw5rw5g4vd-source/pkgs/development/libraries/glibc/default.nix:149 is not supported on ‘x86_64-darwin’, refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)

```

Further, setting `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM` does not help.

**Additional context**

Add any other context about the problem here.

**Notify maintainer**

@jonringer @manveru 

**Metadata**

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.4.0, macOS 10.15.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixpkgs-20.09pre240394.ca3fa9c32a4"`
 - nixpkgs: `/nix/store/8bz4hy23zy32ijh96wz8v3s6mr8ndlnm-source`


Maintainer information:
```yaml
attribute:
- vault
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129443
