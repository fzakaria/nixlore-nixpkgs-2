From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to configure libvirtd exit timeout
Date: Tue, 02 Aug 2022 16:55:47 +0000
Message-ID: <184853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184853
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have a VM that passthroughs the only GPU on my system. When it starts, graphic session crashes as well as virt-manager, nothing is connected to libvirtd socket and it exits after 120 seconds. When I shutdown the VM and qemu exits, nothing can do post-VM cleanup and return acquired devices to the host system. The solution would be to disable the timeout, but it's hardcoded: https://github.com/NixOS/nixpkgs/blob/5857574d45925585baffde730369414319228a84/nixos/modules/virtualisation/libvirtd.nix#L348.

### Steps To Reproduce
Steps to reproduce the behavior:
1. See at libvirtd module options...

### Expected behavior
libvirtd allows me to change the timeout

### Notify maintainers
@fpletz @globin @lovesegfault

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.12-zen1, NixOS, 22.11 (Raccoon), 22.11.20220721.a65b5b3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/etc/static/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184853
