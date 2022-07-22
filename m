From: "korfuri" <korfuri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross-compiling nixos for armv6l failing to build File-ShareDir
Date: Fri, 22 Jul 2022 20:17:26 +0000
Message-ID: <182502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182502
X-GitHub-Login: korfuri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to compile NixOS for the Raspberry Pi 1. Currently this fails to build even a minimal profile, due to the following depencency chain:
```
nixos-sd-image-22.05.1900.70e3e0ee807-armv6l-linux.img-armv
util-linux-2.37.4.drv
systemd-250.4.drv
intltool-0.51.0.drv
perl5.34.1-XML-Parser-2.46.drv
perl5.34.1-libwww-perl-6.49.drv
perl5.34.1-HTTP-Daemon-6.14.drv 
```
### Steps To Reproduce
Build this configuration:
```
{ config, lib, pkgs, fetchpatch, ... }:
{
  imports = [
    <nixpkgs/nixos/modules/profiles/minimal.nix>
    <nixpkgs/nixos/modules/installer/sd-card/sd-image.nix>
  ];

  nixpkgs.overlays = [
    (self: super: {
      # btrfs-progs by default builds with Python bindings. There's a
      # long-standing issue where python bindings fail to
      # cross-compile because the build system's headers are used
      # instead (and I'm building on x86_64 which has long ints of
      # 64bits, but armv6l has long ints of 32bits and that causes
      # mayhem). The build issue is fixed in unstable by
      # https://github.com/NixOS/nixpkgs/commit/2294dace6ae30d095719a6dd8413242ec61ca8e5
      # but since i don't need python bindings, I'm simply disabling
      # them.
      btrfs-progs = super.btrfs-progs.overrideAttrs (old: old // {
        configureFlags = [ "--disable-python" ];
        installFlags = [];
      });
    })
    
    # https://github.com/NixOS/nixpkgs/issues/126755#issuecomment-869149243
    (self: super: {
      makeModulesClosure = x:
        super.makeModulesClosure (x // { allowMissing = true; });
    })
  ];
  
  boot.loader.grub.enable = false;
  boot.loader.generic-extlinux-compatible.enable = true;

  boot.consoleLogLevel = lib.mkDefault 7;
  boot.kernelPackages = pkgs.linuxKernel.packages.linux_rpi1;

  networking.useDHCP = true;
  networking.hostName = "raspi1";

  environment.systemPackages = [ pkgs.hello ];
  
  services.openssh.enable = true;

  services.nginx = {
    enable = true;
    statusPage = true;
  };
  networking.firewall.allowedTCPPorts = [ 80 443 ];  # for some reason, there's no services.nginx.openFirewall
  
  system.stateVersion = "22.05";
}
```
This fails with:
```
[...]
Can't load module IO, dynamic loading not available in this perl.
  (You may need to build a new perl executable which either supports
  dynamic loading or has the IO module statically linked into it.)
 at /nix/store/x6gra8lrs0zlml85vspm2zxvlssh7wqb-perl-armv6l-unknown-linux-gnueabihf-5.34.1/lib/perl5/5.34.1/armv6l-linux/IO/Handle.pm line 268.
Compilation failed in require at /nix/store/x6gra8lrs0zlml85vspm2zxvlssh7wqb-perl-armv6l-unknown-linux-gnueabihf-5.34.1/lib/perl5/5.34.1/armv6l-linux/IO/Handle.pm line 268.
BEGIN failed--compilation aborted at /nix/store/x6gra8lrs0zlml85vspm2zxvlssh7wqb-perl-armv6l-unknown-linux-gnueabihf-5.34.1/lib/perl5/5.34.1/armv6l-linux/IO/Handle.pm line 268.
Compilation failed in require at /nix/store/x6gra8lrs0zlml85vspm2zxvlssh7wqb-perl-armv6l-unknown-linux-gnueabihf-5.34.1/lib/perl5/5.34.1/armv6l-linux/IO/Seekable.pm line 100.
BEGIN failed--compilation aborted at /nix/store/x6gra8lrs0zlml85vspm2zxvlssh7wqb-perl-armv6l-unknown-linux-gnueabihf-5.34.1/lib/perl5/5.34.1/armv6l-linux/IO/Seekable.pm line 100.
Compilation failed in require at /nix/store/x6gra8lrs0zlml85vspm2zxvlssh7wqb-perl-armv6l-unknown-linux-gnueabihf-5.34.1/lib/perl5/5.34.1/armv6l-linux/IO/File.pm line 132.
BEGIN failed--compilation aborted at /nix/store/x6gra8lrs0zlml85vspm2zxvlssh7wqb-perl-armv6l-unknown-linux-gnueabihf-5.34.1/lib/perl5/5.34.1/armv6l-linux/IO/File.pm line 132.
Compilation failed in require at inc/latest/private.pm line 10.
BEGIN failed--compilation aborted at inc/latest/private.pm line 10.
Compilation failed in require at inc/latest.pm line 5.
Compilation failed in require at Makefile.PL line 18.
BEGIN failed--compilation aborted at Makefile.PL line 18.
error: builder for '/nix/store/yayy08fj1fc19wi9ck2g2pl1dhz4cvdv-perl5.34.1-File-ShareDir-armv6l-unknown-linux-gnueabihf-1.118.drv' failed with exit code 255;
       last 10 log lines:
       > BEGIN failed--compilation aborted at /nix/store/x6gra8lrs0zlml85vspm2zxvlssh7wqb-perl-armv6l-unknown-linux-gnueabihf-5.34.1/lib/perl5/5.34.1/armv6l-linux/IO/Handle.pm line 268.
       > Compilation failed in require at /nix/store/x6gra8lrs0zlml85vspm2zxvlssh7wqb-perl-armv6l-unknown-linux-gnueabihf-5.34.1/lib/perl5/5.34.1/armv6l-linux/IO/Seekable.pm line 100.
       > BEGIN failed--compilation aborted at /nix/store/x6gra8lrs0zlml85vspm2zxvlssh7wqb-perl-armv6l-unknown-linux-gnueabihf-5.34.1/lib/perl5/5.34.1/armv6l-linux/IO/Seekable.pm line 100.
       > Compilation failed in require at /nix/store/x6gra8lrs0zlml85vspm2zxvlssh7wqb-perl-armv6l-unknown-linux-gnueabihf-5.34.1/lib/perl5/5.34.1/armv6l-linux/IO/File.pm line 132.
       > BEGIN failed--compilation aborted at /nix/store/x6gra8lrs0zlml85vspm2zxvlssh7wqb-perl-armv6l-unknown-linux-gnueabihf-5.34.1/lib/perl5/5.34.1/armv6l-linux/IO/File.pm line 132.
       > Compilation failed in require at inc/latest/private.pm line 10.
       > BEGIN failed--compilation aborted at inc/latest/private.pm line 10.
       > Compilation failed in require at inc/latest.pm line 5.
       > Compilation failed in require at Makefile.PL line 18.
       > BEGIN failed--compilation aborted at Makefile.PL line 18.
       For full logs, run 'nix log /nix/store/yayy08fj1fc19wi9ck2g2pl1dhz4cvdv-perl5.34.1-File-ShareDir-armv6l-unknown-linux-gnueabihf-1.118.drv'.
error: 1 dependencies of derivation '/nix/store/0ngy6jclf4ircx2xmn2rxgchbqzjljkg-perl5.34.1-Module-Build-Tiny-armv6l-unknown-linux-gnueabihf-0.039.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zsxfzqfz3p06mhxh40c43mdhsj6z163r-perl5.34.1-HTTP-Daemon-armv6l-unknown-linux-gnueabihf-6.14.drv' failed to build
building '/nix/store/pbyv9sl1qn3gfb035ybhgy2xcfqnykjz-pytest-check-hook.drv'...
error: 1 dependencies of derivation '/nix/store/ln7610janisj8s3b0bcj42ki7068j4bh-perl-armv6l-unknown-linux-gnueabihf-5.34.1-env.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-linux-armv6l-unknown-linux-gnueabihf-5.15.32-1.20220331.drv-2/source/arch/arm': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-llvm-14.0.1.drv-3/llvm-src-14.0.1/llvm/test/CodeGen/AArch64': Directory not empty
error: 1 dependencies of derivation '/nix/store/ya76lj0p5j48qahpkwab52n66z0ygbhk-nixos-system-raspi1-22.05.1900.70e3e0ee807.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i1l055ngms19d6y2ggh4n8qa9sbb7j86-ext4-fs.img.zst-armv6l-unknown-linux-gnueabihf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yhj5r0ha8zg8h3g0g8qfh71c8p011v6x-nixos-sd-image-22.05.1900.70e3e0ee807-armv6l-linux.img-armv6l-unknown-linux-gnueabihf.drv' failed to build
```
### Expected behavior
This builds a sd image working for the raspberry pi 1. This was the case a couple weeks ago.

### Additional context
I suspect this is caused by 3edf750956f235aee8c4a1f06fbb80bb096d92c9 updating Perl's HTTP-Daemon to 6.14. This happened before in #112173 (in https://github.com/NixOS/nixpkgs/commit/a0d34c753b85e8207510f0e4d9001906250973e4, reverted in https://github.com/NixOS/nixpkgs/commit/33fd4153ccaf390df83a0400b7fd71833d6ba903). However, this time, the version bump came hand-in-hand with a CVE patch in 6308561c52d606e6a8a78f5c1106b679767a899b so I don't think rolling back is wise. The proper fix probably has to do with Perl dependencies, but I don't know anything about Perl so I haven't figured out how to fix that yet.

### Notify maintainers
There doesn't seem to be a maintainer set for most perl packages, so notifying @stigtsp who merged the CVE fixes and version bump.

### Metadata
```console
[korfuri@kelyus:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.53, NixOS, 22.05 (Quokka), 22.05.1900.70e3e0ee807`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(korfuri): `""`
 - channels(root): `"home-manager, nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182502
