From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix-rebuild` doesn't work for targets with a different architecture
Date: Wed, 09 Nov 2022 15:47:21 +0000
Message-ID: <200398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200398
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`nix-rebuild` doesn't work for targets with a different architecture

### Steps To Reproduce

Have a AArch64 Raspberry Pi and an x86_64 workstation.

Using the flake [RyanGibb/nixos](github.com/RyanGibb/nixos):
```
$ sudo nixos-rebuild switch --flake /etc/nixos#rasp-pi --build-host rasp-pi --target-host rasp-pi
error: a 'aarch64-linux' with features {} is required to build '/nix/store/9h2wxggmp52bzwshfjxygnq1nj3k1xbc-nixos-rebuild.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
```

It does not seem to pick up `--build-host rasp-pi`.

If we set `builders`...
```
$ sudo nixos-rebuild switch --flake /etc/nixos#rasp-pi --build-host rasp-pi --target-host rasp-pi --builders 'ssh://rasp-pi aarch64-linux'
/nix/store/xcvbianp6ljciij03i7nhgiql0vz652a-nixos-rebuild/bin/nixos-rebuild: line 375: /nix/store/1gjq7k2a4ry774a8x9a8vgf9x3lflisk-coreutils-9.1/bin/mktemp: cannot execute binary file: Exec format error
```

I suspect the AArchf64 `mktemp` binary is being called on the NixOS machine. Using `--no-build-nix` does not make a difference.

### Expected behavior

The script to evaluate the Nix expression locally but build derivations remotely using the Pi, and deploy on the Pi.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

Not sure who maintains `nixos-rebuild`, but looking at https://github.com/NixOS/nixpkgs/commits/master/pkgs/os-specific/linux/nixos-rebuild, it seems @rnhmjoj and @jonringer have touched it recently.

### Metadata

```console
[workstation] $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.75, NixOS, 22.11 (Raccoon), 22.11.20221031.d40fea9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(ryan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

[workstation] $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.75, NixOS, 22.11 (Raccoon), 22.11.20221031.d40fea9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200398
