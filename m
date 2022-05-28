From: "in-pursuit-of-ash" <in-pursuit-of-ash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtualising AArch64 with UEFI - virt-manager complains about insufficient block storage
Date: Sat, 28 May 2022 21:31:33 +0000
Message-ID: <175202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175202
X-GitHub-Login: in-pursuit-of-ash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I tried to create a virtual machine using virt-manager, but before starting the installation, virt-manager throws the error:
```
Unable to complete install: 'internal error: qemu unexpectedly closed the monitor: 2022-05-28T20:56:21.969616Z qemu-system-aarch64: device requires 67108864 bytes, block backend provides 3653632 bytes'
```

### Steps To Reproduce
Steps to reproduce the behaviour:
1. Inside virt-manager, create a new virtual machine.
2. Select the `aarch64` architecture.

   Note: after doing this, virt-manager disables all the installation source options except importing existing disk image and manual install, and shows a warning: `Warning: Failed to setup UEFI: Did not find any UEFI binary path for arch 'aarch64'`
3. select nixos-unstable as the installed system. (I am unsure if this is relevant)
4. Leave the memory & CPU options at their defaults (3072 MiB memory, 1 CPU)
5. Select the 'customize configuration before install' checkbox.
6. Change the firmware to `UEFI x86_64: /run/libvirt/nix-ovmf/OVMF_CODE.fd`

   Note: The x86_64 here seems suspicious to me, but I'm not sure if it's a problem or not.
8. Begin the installation
9. The aforementioned error pops up.

### Expected behavior
I am allowed to continue installing the OS.

### Screenshots

The warning after selecting the aarch64 arch:
![image](https://user-images.githubusercontent.com/43645405/170843053-02cbce7e-308c-43a6-ae2a-eeb9f380c5e5.png)

The configuration dialogue:
![image](https://user-images.githubusercontent.com/43645405/170843000-e8d233f3-d533-43bb-b648-23bbf16ae15a.png)

### Additional context

Please note that my understanding of virtualisation and related topics is extremely limited, so while I'd love to try to find out anything that I can, I do not have any idea about how to even begin diagnosing or solving the problem.

Probably expected, but the size that it is complaining about being too low (3653632) is exactly equal to the size of `/run/libvirt/nix-ovmf/OVMF_CODE.fd`.

### Notify maintainers
I am unsure who to ping about this, but my guess would be:
Maintainers of `libvirt`: @fpletz @globin @lovesegfault 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.39, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager, nixos-21.11.336020.2128d0aa28e, nixos-unstable-22.05pre356180.d5f23787297"`
 - channels(frantisek_hanzlik): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175202
