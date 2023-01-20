From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Debugpy shouldn't depend on gdb on aarch64-darwin
Date: Fri, 20 Jan 2023 12:25:36 +0000
Message-ID: <211763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211763
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. On aarch64-darwin try opening nix-shell with such `shell.nix`
```{ pkgs ? import <nixpkgs> {} }:
let
  wikiPackages = p: with p; [
    jupyter
    p.callPackage ./debugpy.nix
  ];
  wikiPython = pkgs.python3.withPackages wikiPackages;
in wikiPython.env
```
### Build log
```
error: Package ‘gdb-12.1’ in /nix/store/xjnqi1lisxfwc48i91k1pl5sibmlp7lw-nixpkgs/nixpkgs/pkgs/development/tools/misc/gdb/default.nix:138 is not supported on ‘aarch64-darwin’, refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```
### Additional context
Removing gdb fixes the problem, but it definitely should be mainstreamed and given it's own subpackage or smth

### Notify maintainers
@kira-bruneau

### Metadata
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.2.0, macOS 13.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixpkgs"`
 - channels(weethet): `"darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211763
