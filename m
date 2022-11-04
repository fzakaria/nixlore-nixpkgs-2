From: "kchibisov" <kchibisov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Doesn't boot with root on nvme on aarch64
Date: Fri, 04 Nov 2022 19:42:10 +0000
Message-ID: <199552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199552
X-GitHub-Login: kchibisov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I can't get to boot `aarch64` system on nvme (Tried explicitly putting nvme into initrd, different initrd options, ect, ect, nothing helps).

The system is UEFI based (using Tow-Boot) with emmc and nvme drives attached to it.
During boot it's getting stuck on finding (waiting for device timeouts) nvme drives and fails to do so.

The initramfs contains the modules for nvme, etc, etc. I see them being added when `initrd`
builds and I also explicitly added them as modules. The kernel does provide the modules.
Everything I use is from `nixpkgs`, the kernel is latest available.


The same system boots fine and operates normally if I put root on `emmc` and
the rest into `nvme` (swap and home particions). 

The system is `Rock Pi 4B` with an nvme drive.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.0.5, NixOS, 22.05 (Quokka), 22.05.3935.b3a8f7ed267`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05"`
 - channels(kchibisov): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199552
