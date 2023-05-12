From: "kpe" <kpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ecryptfs
Date: Fri, 12 May 2023 23:30:48 +0000
Message-ID: <231554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231554
X-GitHub-Login: kpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. add `ecryptfs` in `boot.supportedFilesystems`:
```nix
{ config, lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # ecryptfs
    # ecryptfs-helper
  ];
  boot.supportedFilesystems = [ "ecryptfs" ];
  # security.pam.enableEcryptfs = true;
}
```

### Build log

```
building Nix...
building the system configuration...
these 3 derivations will be built:
  /nix/store/10k8pcn4fw6v33ma9y60v85kgvwb4281-etc.drv
  /nix/store/426w9k1f1hdkpwnizpn9zlha520qhsfz-initrd-linux-6.3.1.drv
  /nix/store/wzfpa9pahj5767n3prxazw6c04dcdz37-nixos-system-nix-22.11.4091.a08e061a4ee.drv
building '/nix/store/10k8pcn4fw6v33ma9y60v85kgvwb4281-etc.drv'...
building '/nix/store/426w9k1f1hdkpwnizpn9zlha520qhsfz-initrd-linux-6.3.1.drv'...
/bin -> /nix/store/km7nxvfj7ni3p8mvy7snmr145hgvxic9-initrd-bin-env/bin
/etc/crypttab -> /nix/store/csnda85fwff717ypl2rrwiqi6gsx70sv-initrd-crypttab
/etc/fstab -> /nix/store/hqzixlv44rb9zx0195p5c8r7nhfnx894-initrd-fstab
/etc/initrd-release -> /nix/store/fj5lk12rclvvb39dnsxdsacxd185jvfh-initrd-release
/etc/kbd/keymaps -> /nix/store/32kzfalq9xwjycp5jbjprifp96rhrsbl-console-env/share/keymaps
/etc/modprobe.d/debian.conf -> /nix/store/b3l9qmvisdkv0bxd5c18xma0qm88gz2v-kmod-debian-aliases.conf-22-1.1
/etc/modprobe.d/nixos.conf -> /nix/store/7jii5dqc23lmc5jsjlvw052bhj0a3an2-etc-nixos.conf
/etc/modprobe.d/systemd.conf -> /nix/store/7kp81fdwds9jks1zd1p0dql3imssrihw-systemd-stage-1-251.15/lib/modprobe.d/systemd.conf
/etc/modprobe.d/ubuntu.conf -> /nix/store/0q4cja14zv440va2jcwgpyzb71v7mi18-initrd-kmod-blacklist-ubuntu
/etc/modules-load.d/nixos.conf -> /nix/store/mdhayw921si4dkywqhvz7wcglr3wy748-initrd-nixos.conf
/etc/os-release -> /nix/store/fj5lk12rclvvb39dnsxdsacxd185jvfh-initrd-release
/etc/passwd -> /nix/store/7d5hgpsqbamxilzmnk1jhqsmjs3iybz2-fake-nss/etc/passwd
/etc/shadow -> /nix/store/kc726ddgpb6cm815mbgs971snp0a3l07-initrd-shadow
/etc/sysctl.d/nixos.conf -> /nix/store/7zr5996hbvv3shkwgpdip96pqyq5v6bw-initrd-nixos.conf
/etc/systemd/network -> /nix/store/ry2nqp54q0yll7qw4f0l7wyxw18rg615-initrd-link-units
/etc/systemd/system -> /nix/store/w076xcn3igazwd6awh0z6lmf68bncd0w-initrd-units
/etc/systemd/system.conf -> /nix/store/i6nsdk69wbkk76r5zkmqlam6kjzigdp9-initrd-system.conf
/etc/udev/rules.d -> /nix/store/nk1x9b82pbz13zkpc7shld07fdzr28m7-initrd-udev-rules
/etc/vconsole.conf -> /nix/store/6168vfb9njr0bkdargljy5fslh5ndchh-vconsole.conf
/init -> /nix/store/7kp81fdwds9jks1zd1p0dql3imssrihw-systemd-stage-1-251.15/lib/systemd/systemd
/lib/firmware -> /nix/store/4agjkgkzm2ivl1312l5vn99piybrgmgg-linux-6.3.1-modules-shrunk/lib/firmware
/lib/modules -> /nix/store/4agjkgkzm2ivl1312l5vn99piybrgmgg-linux-6.3.1-modules-shrunk/lib/modules
/sbin -> /nix/store/km7nxvfj7ni3p8mvy7snmr145hgvxic9-initrd-bin-env/sbin
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/vnwdak3n1w2jjil119j65k8mw1z23p84-glibc-2.35-224/lib/libnss_files.so.2"
Warning: Couldn't satisfy dependency ld-linux-x86-64.so.2 for "/nix/store/vnwdak3n1w2jjil119j65k8mw1z23p84-glibc-2.35-224/lib/libc.so.6"
Warning: Couldn't satisfy dependency libsystemd-shared-251.so for "/nix/store/7kp81fdwds9jks1zd1p0dql3imssrihw-systemd-stage-1-251.15/lib/systemd/libsystemd-core-251.so"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/vnwdak3n1w2jjil119j65k8mw1z23p84-glibc-2.35-224/lib/libm.so.6"
Warning: Couldn't satisfy dependency ld-linux-x86-64.so.2 for "/nix/store/vnwdak3n1w2jjil119j65k8mw1z23p84-glibc-2.35-224/lib/libm.so.6"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/vnwdak3n1w2jjil119j65k8mw1z23p84-glibc-2.35-224/lib/libpthread.so.0"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/vnwdak3n1w2jjil119j65k8mw1z23p84-glibc-2.35-224/lib/libdl.so.2"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/vnwdak3n1w2jjil119j65k8mw1z23p84-glibc-2.35-224/lib/libgcc_s.so.1"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/vnwdak3n1w2jjil119j65k8mw1z23p84-glibc-2.35-224/lib/librt.so.1"
Error: Os { code: 17, kind: AlreadyExists, message: "File exists" }
error: builder for '/nix/store/426w9k1f1hdkpwnizpn9zlha520qhsfz-initrd-linux-6.3.1.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/wzfpa9pahj5767n3prxazw6c04dcdz37-nixos-system-nix-22.11.4091.a08e061a4ee.drv' failed to build
~/.dotfiles/nixos
```

### Additional context

Adding `ecryptfs` to only `environment.systemPackages` doesn't fail, but as soon as it is added in `boot.supportedFilesystem` or `security.pam.enableEcryptfs` is set, I see this cryptic "AlreadyExists" error.

Is this a problem with ecryptfs or something else, looks like initrd can't be built? 

### Notify maintainers
@obadz 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.1, NixOS, 22.11 (Raccoon), 22.11.4091.a08e061a4ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11"`
 - channels(kpe): `"home-manager-22.11.tar.gz, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231554
