From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirt: can't run EFI VMs on aarch64-darwin
Date: Mon, 07 Nov 2022 23:10:11 +0000
Message-ID: <200104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200104
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On my M1 Mac, with homebrew-installed libvirt / qemu-system-aarch64, I'm able to run the VM defined in the config below without issue. However with libvirt / qemu installed via nix, I get:
```console
$ virsh start nixosvm
error: Failed to start domain 'nixosvm'
error: operation failed: Unable to find any firmware to satisfy 'efi'
```
Some possibly related discussion [here](https://github.com/NixOS/nixpkgs/issues/115996#issuecomment-1288177349).
```xml
<domain type='hvf' xmlns:qemu='http://libvirt.org/schemas/domain/qemu/1.0'>
    <name>nixos</name>
    <uuid>3AF351D4-33FA-4CE8-8114-B5EB617E65E5</uuid>
    <memory unit='GiB'>2</memory>
    <cpu mode='custom' match="exact">
       <model>host</model>
    </cpu>
    <vcpu>2</vcpu>
    <features>
        <gic version='2'/>
    </features>
    <os firmware='efi'>
        <type arch='aarch64' machine='virt'>hvm</type>
    </os>
    <clock offset='localtime'/>
    <devices>
        <emulator>/opt/homebrew/bin/qemu-system-aarch64</emulator>
        <controller type='usb' model='qemu-xhci'/>
        <disk type='file' device='disk'>
            <driver name='qemu' type='qcow2'/>
            <source file='/Users/n8henrie/vms/storage/nixos.qcow2'/>
            <target dev='vda' bus='virtio'/>
            <boot order='1'/>
        </disk>
        <console type='pty'>
            <target type='serial'/>
        </console>
        <input type='tablet' bus='usb'/>
        <input type='keyboard' bus='usb'/>
        <graphics type='vnc' port='5900' listen='127.0.0.1' passwd='changeme'/>
        <video>
            <model type='virtio' vram='32768'/>
        </video>
    </devices>
    <seclabel type='none'/>
    <qemu:commandline>
        <qemu:arg value='-machine'/>
        <qemu:arg value='highmem=off'/>
        <qemu:arg value='-netdev'/>
        <qemu:arg value='user,id=n1,hostfwd=tcp::2223-:22'/>
        <qemu:arg value='-device'/>
        <qemu:arg value='virtio-net-pci,netdev=n1,bus=pcie.0,addr=0x19'/>
    </qemu:commandline>
</domain>
```
Looking at the [homebrew package for libvirt](https://github.com/Homebrew/homebrew-core/blob/HEAD/Formula/libvirt.rb), they're explicitly setting `qemu_datadir`; adding this seems to resolve the issue:
```nix
      (libvirt.overrideAttrs
        (old: {
          mesonFlags = old.mesonFlags ++ [ "-Dqemu_datadir=${unstable.qemu}/share/qemu" ];
          postPatch = old.postPatch + ''
            sed -i '/domaincapstest/d' tests/meson.build
            sed -i '/qemufirmwaretest/d' tests/meson.build
            sed -i '/qemuvhostusertest/d' tests/meson.build
        }))
```
I'm not sure whether disabling those failing tests is a reasonable thing to do.
```console
$ virsh start nixosvm
Domain 'nixosvm' started
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. add `libvirt` to `systemPackages` in `nix-darwin`
2.
```console
$ virsh define nixos.xml
$ virsh start nixosvm
```
### Expected behavior
A clear and concise description of what you expected to happen.

Should run without `Unable to find any firmware to satisfy 'efi'`, like it does with homebrew.

### Notify maintainers

@fpletz @globin @lovesegfault

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.1.0, macOS 13.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(n8henrie): `"darwin, nixpkgs"`
 - channels(root): `""`
 - nixpkgs: `/Users/n8henrie/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200104
