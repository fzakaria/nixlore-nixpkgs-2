From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: i18n.inputMethod.fcitx5.enableRimeData: nixpkgs breaks older home-manager releases in an obscure manner
Date: Wed, 12 Apr 2023 19:34:29 +0000
Message-ID: <225932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225932
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Failing to switch a `nixosConfiguration` in a flake that follows `nixos-unstable`.
Getting a seemingly irrelevant message: `"error: fcitx-engines is deprecated, please use fcitx5 instead"`.
This is despite:
```
❯ nix eval .#nixosConfigurations.cs-338.config.i18n.inputMethod.enabled
null
❯ nix eval .#nixosConfigurations.cs-338.config.i18n.inputMethod.package
null
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. I assume, you just build a `nixosSystem` from the current nixos-unstable channel's nixpgks. I haven't checked yet

### Expected behavior
Successful build and switch

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.19, NixOS, 23.05 (Stoat), 23.05.20230314.7067edc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(ss): `"nixgl"`
 - channels(root): `"nixgl, nixos-21.05.2132.733682c3292"`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
❯ nix flake metadata
...
Last modified: 2023-04-11 21:49:14
Inputs:
...
├───nixpkgs: github:NixOS/nixpkgs/3fb8eedc450286d5092e4953118212fa21091b3b
...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225932
