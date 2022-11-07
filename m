From: "Petemir" <Petemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Broken_package_=E2=80=98qtwebengine-6.4.0=E2=80=99_in_aarch64?=
Date: Mon, 07 Nov 2022 15:32:30 +0000
Message-ID: <200036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200036
X-GitHub-Login: Petemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Trying to install calibre on an aarch64 system fails, it only works (after a few hours) after I enable broken packages.
2. cmd to run: `nix run nixpkgs#calibre`

### Build log
```
error: Package ‘qtwebengine-6.4.0’ in /nix/store/b7dfpkp8bqzcqgxbrif5x69kd2cdi89f-source/pkgs/development/libraries/qt-6/modules/qtwebengine.nix:243 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```

### Notify maintainers

@milahu  @NickCao 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.71, NixOS, 22.11 (Raccoon), 22.11pre422531.d40fea9aeb8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200036
