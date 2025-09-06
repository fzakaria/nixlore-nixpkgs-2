From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: config.zswap
Date: Sat, 06 Sep 2025 02:26:22 +0000
Message-ID: <119244.c3260227751@nixpkgs.nixlore.dev>
In-Reply-To: <119244@nixpkgs.nixlore.dev>
References: <119244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119244#issuecomment-3260227751
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@illdefined , whats a good config to disable zswap writeback to use the swap space only for hibernation? E.g for arch:
- https://wiki.archlinux.org/title/Power_management/Suspend_and_hibernate#Disable_zswap_writeback_to_use_the_swap_space_only_for_hibernation
- https://aur.archlinux.org/packages/zswap-disable-writeback
```PKGBUILD
# Maintainer: nl6720 <nl6720@archlinux.org>
pkgname=zswap-disable-writeback
pkgver=1
pkgrel=1
pkgdesc='Disable zswap writeback using systemd cgroup configuration'
arch=('any')
url='https://aur.archlinux.org/packages/zswap-disable-writeback'
license=('0BSD')

package() {
        local _unit_type
        install -d "${pkgdir}/usr/lib/systemd/"{system,user}/{scope,service,slice,socket,mount,swap}.d/ "${pkgdir}/usr/lib/tmpfiles.d/"

        for _unit_type in {scope,service,slice,socket,mount,swap}; do
                printf '[%s]\nMemoryZSwapWriteback=false\n' "${_unit_type^}" >"${pkgdir}/usr/lib/systemd/system/${_unit_type}.d/zswap-disable-writeback.conf"
                cp -a -- "${pkgdir}/usr/lib/systemd/"{system,user}"/${_unit_type}.d/zswap-disable-writeback.conf"
        done
        printf 'w\t/sys/fs/cgroup/memory.zswap.writeback\t-\t-\t-\t-\t0\n' >"${pkgdir}/usr/lib/tmpfiles.d/zswap-disable-writeback.conf"
}
```
