From: "kchibisov" <kchibisov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Won't boot when root on raid0 with `boot.initrd.systemd=true`
Date: Fri, 04 Nov 2022 19:28:37 +0000
Message-ID: <199551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199551
X-GitHub-Login: kchibisov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The system doesn't boot being stuck at systemd looking for device by uuid. 
My disks setup is relatively simple. I have 2 nvme disks in raid0 with ext4 on them.
So nothing really special. The exact same config without `boot.initrd.systemd` works fine.

### Steps To Reproduce

Do `boot.initrd.systemd.enable = true;` having root on software `mdadm` raid.

The systemd will stuck looking for the disk by uuid and won't be able to find it...

### Expected behavior

It boots and the default initrd with systemd could figure out that I have root on raid0 (I see 
it adding stuff related, maybe the order it starts things is weird?).

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.6, NixOS, 22.11 (Raccoon), 22.11pre423682.7d09cc075f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199551
