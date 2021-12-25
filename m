From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Base linux config and xanmod config conflict
Date: Sat, 25 Dec 2021 14:51:05 +0000
Message-ID: <152100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152100
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
error: The option `settings.ANDROID_BINDERFS.tristate' has conflicting definition values:
- In `pkgs/os-specific/linux/kernel/common-config.nix': "y"
- In `structuredExtraConfig': "m"
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use xanmod kernel
2. Attempt to upgrade system

### Expected behavior
Clean upgrade

### Additional context
As far as I can see, the issue is that xanmod kernel config has it set to built-in, whereas the common kernel config has it set to a module.

### Notify maintainers
@fortuneteller2k
@lovesegfault

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.2-xanmod1-tt, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(mado): `"home-manager-21.11, nixos-21.11.334769.00f84d37a25, nixos-unstable-22.05pre340324.eac07edbd20"`
 - channels(root): `"nixos-21.11.334769.00f84d37a25, home-manager-21.11, nixos-unstable-22.05pre340324.eac07edbd20"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152100
