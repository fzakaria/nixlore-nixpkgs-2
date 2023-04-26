From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VM fails to boot correctly with additional drives via virtualisation.qemu.drives
Date: Wed, 26 Apr 2023 17:25:03 +0000
Message-ID: <228355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228355
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

NixOS fails to boot when an additional drive is attached. It successfully boots when the vm script is copied and the extra `-drive` parameter is removed.

Stage 1 completes successfully.  Stage 2 fails. The earliest sign something is wrong are messages from systemd during very early boot of the form: `[...]systemd-integritysetup-generator failed with exit status 127.`.
```
<<< NixOS Stage 2 >>>

[  108.986761] EXT4-fs (vda): re-mounted. Quota mode: none.
[  108.988017] booting system configuration /nix/store/6bdyci4yddk6khaq0r3yfn1idxl5if5c-nixos-system-nose-23.05.20230421.2362848
running activation script...
[  109.053320] stage-2-init: running activation script...
setting up /etc...[  109.469482] stage-2-init: setting up /etc...

starting systemd...
[  110.821499] systemd[1]: systemd 253.2 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBFDISK +PCRE2 -PWQUALITY +P11KIT -QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -XKBCOMMON +UTMP -SYSVINIT default-hierarchy=unified)
[  110.822543] systemd[1]: Detected virtualization qemu.
[  110.822700] systemd[1]: Detected architecture arm64.

Welcome to NixOS 23.05 (Stoat)!

[  110.889698] systemd[1]: bpf-lsm: Failed to link program; assuming BPF LSM is not available
[  110.974460] (sd-execu[610]: /nix/store/vs51yw4s7xmsqxivap64ry2yfzjhdxji-systemd-253.2/lib/systemd/system-generators/systemd-integritysetup-generator failed with exit status 127.
[  110.977978] (sd-execu[610]: /nix/store/vs51yw4s7xmsqxivap64ry2yfzjhdxji-systemd-253.2/lib/systemd/system-generators/systemd-gpt-auto-generator failed with exit status 127.
[  110.980356] (sd-execu[610]: /nix/store/vs51yw4s7xmsqxivap64ry2yfzjhdxji-systemd-253.2/lib/systemd/system-generators/systemd-cryptsetup-generator failed with exit status 127.
[  111.001806] (sd-execu[610]: /nix/store/vs51yw4s7xmsqxivap64ry2yfzjhdxji-systemd-253.2/lib/systemd/system-generators/systemd-run-generator failed with exit status 127.
[  111.002271] (sd-execu[610]: /nix/store/vs51yw4s7xmsqxivap64ry2yfzjhdxji-systemd-253.2/lib/systemd/system-generators/systemd-hibernate-resume-generator failed with exit status 127.
[  111.002753] (sd-execu[610]: /nix/store/vs51yw4s7xmsqxivap64ry2yfzjhdxji-systemd-253.2/lib/systemd/system-generators/systemd-system-update-generator failed with exit status 127.
[  111.003229] (sd-execu[610]: /nix/store/vs51yw4s7xmsqxivap64ry2yfzjhdxji-systemd-253.2/lib/systemd/system-generators/systemd-debug-generator failed with exit status 127.
[  111.003687] (sd-execu[610]: /nix/store/vs51yw4s7xmsqxivap64ry2yfzjhdxji-systemd-253.2/lib/systemd/system-generators/systemd-bless-boot-generator failed with exit status 127.
```
Later, services start failing, starting with:
```
[    3.184649] systemd[1]: Failed to start Load Kernel Modules.
[FAILED] Failed to start Load Kernel Modules.
See 'systemctl status systemd-modules-load.service' for details.
```
Context:

I wish to create a nixos VM to run on my aarch64-darwin host. I want to attach additional storage via something like:
```
          virtualisation.qemu.drives = nixpkgs.lib.mkAfter [
            { file = "/Users/peterwaller-arm/nix/home.qcow2"; }
          ];
```
... so that my home directory storage can be managed in a separate volume from the nixos installation.

I am using `nix run github:NixOS/nixpkgs/nixpkgs-unstable#darwin.builder` to create a darwin builder, and then use the following flake:

(Click to expand) flake.nix
```
{
  outputs = { self, nixpkgs }: {
    packages.aarch64-darwin.default = (nixpkgs.lib.nixosSystem {
      system = "aarch64-linux";
      modules = [
        "${nixpkgs}/nixos/modules/virtualisation/qemu-vm.nix"
        {
          virtualisation.host.pkgs = nixpkgs.legacyPackages.aarch64-darwin;
          virtualisation.graphics = false;
          virtualisation.cores = 8;
          virtualisation.memorySize = 4096;
          virtualisation.qemu.drives = nixpkgs.lib.mkAfter [
            {
              file = "/Users/peterwaller-arm/nix/home.qcow2";
            }
          ];
        }
        {
          system.stateVersion = "23.05";
          networking.hostName = "nixos-test";
          services.getty.autologinUser = "root";
        }
      ];
    }).config.system.build.vm;
  };
}
```
### Steps To Reproduce

Steps to reproduce the behavior:
1. Build a VM with the darwin.builder configured.
2. Set `virtualisation.qemu.drives = nixpkgs.lib.mkAfter [` to some local path.
3. Use `qemu-img create` to create the image at that path.
4. Try to boot and see it fail.

### Expected behavior

The machine should boot happily.

### Notify maintainers

(not sure who to CC, run out of time to dig, will try to dig later) @YorikSar  @roberth @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228355
