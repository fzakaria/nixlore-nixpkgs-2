From: "MasseR" <MasseR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Obsidian depends on an electron version that is EOL
Date: Thu, 10 Feb 2022 12:26:27 +0000
Message-ID: <158956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158956
X-GitHub-Login: MasseR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The obsidian tool is dependent on Electron 13.6.9 which is now [end of support](https://www.electronjs.org/releases/stable#end-of-support-for-13xy-1700).

### Steps To Reproduce
Steps to reproduce the behavior:
1. `NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:NixOS/nixpkgs/nixos-unstable#obsidian`

### Expected behavior

To get the package built.

### Screenshots

```
error: Package ‘electron-13.6.9’ in /nix/store/zwbw7dknw89ai257hicmwv8lhid3qb62-source/pkgs/development/tools/electron/generic.nix:26 is marked as insecure, refusing to evaluate.


       Known issues:
        - Electron version 13.6.9 is EOL

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) for `nixos-rebuild` you can add ‘electron-13.6.9’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "electron-13.6.9"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘electron-13.6.9’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "electron-13.6.9"
              ];
            }
(use '--show-trace' to show detailed location information)
```

### Additional context


### Notify maintainers

@ConradMearns @zaninime 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.98, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `""`
 - nixpkgs: `/nix/store/iy1bglqpc4rhbxf53m3ig0jd61w4qpcq-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158956
