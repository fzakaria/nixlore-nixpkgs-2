From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mininet is completely broken
Date: Sun, 05 Feb 2023 10:53:04 +0000
Message-ID: <214730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214730
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In its current state, Mininet is unusable. The wrapper does not work correctly - the `mn` executable can't find the `mininet` modules. Moreover, it seems that the version of openswitch in nixpkgs is not compatible: it calls the `dpctl` command, and even symlinking `ovs-dpctl` to `dpctl` does not work, as the they use e.g. `deldp` instead of the current `del-dp`. Going through Mininet sources and install scripts, it looks like they use v1.4?

### Steps To Reproduce
Steps to reproduce the behavior:
1. set `programs.mininet.enable = true`
2. run `sudo mn`

### Notify maintainers
@teto

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.2, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-21.11, nixos-21.11.334934.8a053bc2255, nixos-unstable-22.05pre342264.5b091d4fbe3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214730
