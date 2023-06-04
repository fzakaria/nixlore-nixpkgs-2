From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 23.05: System asks for password for the encrypted SWAP partition that is not configured to mount
Date: Sun, 04 Jun 2023 23:12:50 +0000
Message-ID: <235984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235984
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have an encrypted swap partition but I don’t use it by default. I have `swapDevices` set to an empty list (though `zramSwap` is enabled if that matters). Other encrypted partitions are specified in `boot.initrd.luks.devices` where the swap one is commented. In 22.11 it was working just fine but after migrating to 23.05 the system started to ask me for the master password to unlock the encrypted swap device at boot and on rebuild.

During boot I can press Enter 3 times, so it would try to unlock 3 times, then it fails and continue booting without mounting the swap.

When I try to `sudo nixos-rebuild switch` it will fail unless I actually provide a correct password and unlock the swap (the swap actually will be enabled after I provide the correct password).

I would like to tell the system somehow to not unlock and/or mount any swap when I’m not asking it to do so.

### Steps To Reproduce

Reproduces on 23.05, does not reproduce on 22.11.

Steps to reproduce the behavior:

1. Have an encrypted LUKS2 swap partition (maybe unencrypted one would just silently mount) that’s not unlocked and not mounted
2. Set the `swapDevices = [];`
3. Run `sudo nixos-rebuild switch`
4. Observe it asking for the swap partition encryption password

Or replace pt. 3 with “Reboot".

### Expected behavior

I expect the system to not try to unlock and/or mount any swap I didn’t ask it for.

### Additional context

I have `zramSwap` enabled if that is important to note.

### Metadata

``` console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.5, NixOS, 23.05 (Stoat), 23.05.457.f0ba8235153`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos, nixos-unstable"`
 - channels(wenzel): `"nixpkgs-test"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

``` console
$ nixos-version
23.05.457.f0ba8235153 (Stoat)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235984
