From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bbr cannot be used on default kernel for `aarch64`, `CONFIG_TCP_CONG_BBR` is not set
Date: Sat, 09 Oct 2021 00:58:54 +0000
Message-ID: <141051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141051
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I set up an `aarch64` box and want to set `bbr` using `sysctl net.ipv4.tcp_congestion_control=bbr`, but I get an error: `sysctl: setting key "net.ipv4.tcp_congestion_control": No such file or directory`.

`zcat /proc/config.gz | grep BBR` outputs nothing.

`zcat /proc/config.gz | grep TCP_CONG` outputs:
```
# CONFIG_TCP_CONG_ADVANCED is not set
CONFIG_TCP_CONG_CUBIC=y
CONFIG_DEFAULT_TCP_CONG="cubic"
```

If `CONFIG_TCP_CONG_ADVANCED` is enabled, `CONFIG_TCP_CONG_BBR` will be enabled by default.

It will be great to enable `bbr` for the default kernel so that people don't need to build their own kernel to use `bbr`.

Maybe this [PR](https://github.com/NixOS/nixpkgs/pull/48604) is related.


### Steps To Reproduce
Steps to reproduce the behavior:
1. set up an `aarch64` box
2. try to enable `bbr` using `sysctl net.ipv4.tcp_congestion_control=bbr`
3. you get an error `sysctl: setting key "net.ipv4.tcp_congestion_control": No such file or directory`

### Expected behavior
no error appears and `bbr` is enabled


### Additional context
My related config is as follows:
```
{
  imports = [
    (modulesPath + "/profiles/qemu-guest.nix")
  ];

  boot = {
    initrd.availableKernelModules = [ "xhci_pci" "virtio_pci" "usbhid" ];
    # kernelPatches = [
    #   {
    #     name = "enable bbr";
    #     patch = null;
    #     extraConfig = ''
    #       TCP_CONG_BBR=y
    #     '';
    #   }
    # ];
    # kernel.sysctl = {
    #   "net.ipv4.tcp_congestion_control" = "bbr";
    # };
    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot = {
        enable = true;
      };
    };
    tmpOnTmpfs = true;
  };
}
```

### Notify maintainers
no maintainer for `nixos/pkgs/os-specific/linux/kernel/common-config.nix`
Maybe @c00w is interested.


### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.70, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210922_bcd73eb`
 - nixpkgs: `/nix/store/z7qikyiq6zfhxc7k7721z3zcrlpxy9s6-source`
```

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: nixos/pkgs/os-specific/linux/kernel/common-config.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141051
