From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: config.zswap
Date: Sat, 06 Sep 2025 13:47:59 +0000
Message-ID: <119244.c3262203148@nixpkgs.nixlore.dev>
In-Reply-To: <119244@nixpkgs.nixlore.dev>
References: <119244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119244#issuecomment-3262203148
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@illdefined](https://github.com/illdefined) , whats a good config to disable zswap writeback to use the swap space only for hibernation? E.g for arch:
>
>     * https://wiki.archlinux.org/title/Power_management/Suspend_and_hibernate#Disable_zswap_writeback_to_use_the_swap_space_only_for_hibernation
>
>     * https://aur.archlinux.org/packages/zswap-disable-writeback
>
>
> ```
> # Maintainer: nl6720 <nl6720@archlinux.org>
> pkgname=zswap-disable-writeback
> pkgver=1
> pkgrel=1
> pkgdesc='Disable zswap writeback using systemd cgroup configuration'
> arch=('any')
> url='https://aur.archlinux.org/packages/zswap-disable-writeback'
> license=('0BSD')
> 
> package() {
>         local _unit_type
>         install -d "${pkgdir}/usr/lib/systemd/"{system,user}/{scope,service,slice,socket,mount,swap}.d/ "${pkgdir}/usr/lib/tmpfiles.d/"
> 
>         for _unit_type in {scope,service,slice,socket,mount,swap}; do
>                 printf '[%s]\nMemoryZSwapWriteback=false\n' "${_unit_type^}" >"${pkgdir}/usr/lib/systemd/system/${_unit_type}.d/zswap-disable-writeback.conf"
>                 cp -a -- "${pkgdir}/usr/lib/systemd/"{system,user}"/${_unit_type}.d/zswap-disable-writeback.conf"
>         done
>         printf 'w\t/sys/fs/cgroup/memory.zswap.writeback\t-\t-\t-\t-\t0\n' >"${pkgdir}/usr/lib/tmpfiles.d/zswap-disable-writeback.conf"
> }
> ```
I suppose you could try something like this:
```
config.boot.kernel.sysfs.fs.cgroup."memory.zswap.writeback" = false;
```
To override the setting specifically for all CGroups, you could try a wildcard match like `config.boot.kernel.sysfs.cgroup."*"."memory.zswap.writeback" = false;`, but I am not sure how that would interact with systemd behaviour.

Individual slices can be configured through `config.systemd.slices` (e.g. `config.systemd.slices.system.sliceConfig.MemoryZSwapWriteBack = false`), but perhaps we can instead just create config files like the Arch package does:
```
config.environment.etc = lib.listToAttrs (lib.crossLists (scope: type: {
  name = "systemd/${scope}/${type}.d/zswap-disable-writeback.conf";
  value = {
    text = ''
      [${type}]
      MemoryZSwapWriteback=false
    '';
  };
}) [[ "system" "user" ] [ "scope" "service" "slice" "socket" "mount" "swap" ]]);
```
