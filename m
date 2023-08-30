From: "bfcns" <bfcns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hardware.nvidia.prime BusId does not allow other than numeric values
Date: Wed, 30 Aug 2023 21:09:20 +0000
Message-ID: <252435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252435
X-GitHub-Login: bfcns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The hardware.nvidia.prime.nvidiaBusId, hardware.nvidia.prime.amdgpuBusId does not allow characters that are not numeric.
```
       error: A definition for option `hardware.nvidia.prime.nvidiaBusId' is not of type `string matching the pattern ([[:print:]]+[:@][0-9]{1,3}:[0-9]{1,2}:[0-9])?'. Definition values:
       - In `/nix/store/a7sj1qaglqyl5ry9kfsgxvvc3b7yb3sp-source/asuspc/system/initsystem/boot.nix': "PCI:c:0:0"
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `sudo lshw -c display`
```
  *-display                 
       product: amdgpudrmfb
       physical id: 0
       bus info: pci@0000:0b:00.0
       logical name: /dev/fb0
       version: cf
       width: 64 bits
       clock: 33MHz
       capabilities: pm pciexpress msi bus_master cap_list rom fb
       configuration: depth=32 driver=amdgpu latency=0 resolution=3840,2160
       resources: irq:43 memory:e0000000-efffffff memory:f0000000-f01fffff ioport:d000(size=256) memory:f6900000-f69fffff memory:c0000-dffff
  *-display
       physical id: 0
       bus info: pci@0000:0c:00.0
       version: a1
       width: 64 bits
       clock: 33MHz
       capabilities: pm msi pciexpress bus_master cap_list rom
       configuration: driver=nvidia latency=0
       resources: irq:151 memory:f5000000-f5ffffff memory:c0000000-cfffffff memory:d0000000-d1ffffff ioport:c000(size=128) memory:f6000000-f607ffff
```
3.
```
  hardware.nvidia = {
    prime = {
      sync.enable = true;

      # sudo lshw -c display https://nixos.wiki/wiki/Nvidia
      amdgpuBusId = "PCI:b:0:0";
      nvidiaBusId = "PCI:c:0:0";
    };
```
### Notify maintainers
@Gerg-L @getchoo @Kiskae @GoogleBot42 @Artturin @NickCao @pennae

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.49, NixOS, 23.11 (Tapir), 23.11.20230830.e7f38be`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252435
