From: "WesleyAC" <WesleyAC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ccache doesn't work for linux kernel
Date: Mon, 03 Jan 2022 14:59:55 +0000
Message-ID: <153343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153343
X-GitHub-Login: WesleyAC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I am trying to use ccache to compile the linux kernel with the following config:

```
  programs.ccache.enable = true;
  programs.ccache.packageNames = [ "linuxPackages_latest" ];
  nix.sandboxPaths = [ config.programs.ccache.cacheDir ];
  boot.kernelPackages = pkgs.linuxPackages_latest;
```

But I get the following error:

```
error: attribute 'override' missing, at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/programs/ccache.nix:55:54
```

### Steps To Reproduce

1. Use the four lines above in `/etc/nixos/configuration.nix`
2. Run `nixos-rebuild switch`

### Expected behavior

Kernel is built using ccache.

### Additional context

#62121 may be related?

### Notify maintainers

Not sure who this belongs to :(

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.334247.573095944e7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153343
