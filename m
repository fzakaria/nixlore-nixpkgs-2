From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.binfmt.emulatedSystems requires compiling QEMU
Date: Mon, 13 Mar 2023 20:06:20 +0000
Message-ID: <221056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221056
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Adding a system to `boot.binfmt.emulatedSystems` requires building QEMU from source.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a NixOS system with `boot.binfmt.emulatedSystems` not set
2. Set `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];` in your `configuration.nix`
3. Rebuild the system
4. QEMU will be recompiled from source

### Expected behavior
I would expect the relevant versions of QEMU to be cached.

### Additional context
This happens because the QEMU derivation is being modified with `.override`:
https://github.com/NixOS/nixpkgs/blob/adb03acc9b902e833473efba5ad77dc95039f500/lib/systems/default.nix#L177-L189
Hydra obviously can't find these modified QEMU derivations.

I don't know what the best way to fix this would be. Perhaps we could add all the different architecture specific QEMU versions to `pkgs/top-level/all-packages.nix`? Is there a better solution?

### Notify maintainers
Cc @matthewbauer because you created 9c8fd412248ad907eee7547b19bf3f7583d2c411 many years ago.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.14, NixOS, 22.11 (Raccoon), 22.11.20230302.96e1871`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/mh2gsjjpvckd42b205h9g2fjypximf9d-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221056
