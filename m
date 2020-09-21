From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "/dev/fd/62: No such file or directory" in init script on nixos-unstable(-small)
Date: Mon, 21 Sep 2020 17:06:29 +0000
Message-ID: <97383.c696246634@nixpkgs.nixlore.dev>
In-Reply-To: <97383@nixpkgs.nixlore.dev>
References: <97383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97383#issuecomment-696246634
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I re-bisected (by removing all the skipped commits and building them on a packet.net machine) and got this result:
```
2865490dc23d240fad0dc3eeb7102d10bd259e3c is the first bad commit
commit 2865490dc23d240fad0dc3eeb7102d10bd259e3c
Author: Florian Klink <flokli@flokli.de>
Date:   Fri Jul 31 18:02:33 2020 +0200

    systemd: 245.7 -> 246

 ...e-units-for-uninitialised-encrypted-devic.patch |   6 +-
 ...002-Don-t-try-to-unmount-nix-or-nix-store.patch |   6 +-
 .../linux/systemd/0003-Fix-NixOS-containers.patch  |  10 +-
 .../0004-Look-for-fsck-in-the-right-place.patch    |   4 +-
 ...-Add-some-NixOS-specific-unit-directories.patch | 107 ++++++++++++---------
 ...rid-of-a-useless-message-in-user-sessions.patch |   8 +-
 ...ocaled-timedated-disable-methods-that-cha.patch |  38 ++++----
 .../linux/systemd/0008-Fix-hwdb-paths.patch        |   4 +-
 ...Change-usr-share-zoneinfo-to-etc-zoneinfo.patch |  28 +++---
 ...10-localectl-use-etc-X11-xkb-for-list-x11.patch |   8 +-
 ...-create-statedir-and-don-t-touch-prefixdi.patch |  10 +-
 ...ault-configuration-into-out-share-factory.patch |  71 +++++++-------
 ...stemd-environment-when-calling-generators.patch |   8 +-
 .../0014-add-rootprefix-to-lookup-dir-paths.patch  |   4 +-
 ...tdown-execute-scripts-in-etc-systemd-syst.patch |   8 +-
 ...ep-execute-scripts-in-etc-systemd-system-.patch |   8 +-
 ...-nodes.service-Update-ConditionFileNotEmp.patch |   4 +-
 ...h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch |   4 +-
 pkgs/os-specific/linux/systemd/default.nix         |   6 +-
 19 files changed, 180 insertions(+), 162 deletions(-)
```
cc @flokli: What are the chances this is an issue with the package/one of our patches and not with upstream?

New bisect log, for the curious:
```
git bisect start
# good: [27ff76db67ed179a7b52239c28408b6a47f75066] Merge pull request #89857 from Radvendii/master
git bisect good 27ff76db67ed179a7b52239c28408b6a47f75066
# bad: [0a64ff8152b46d691a0a087598a489c49752d142] oh-my-zsh: 2020-08-28 -> 2020-08-31
git bisect bad 0a64ff8152b46d691a0a087598a489c49752d142
# good: [7b162ee6e7fe8d7d05752b9af823f8a7175c2ecf] abcmidi: 2020.07.28 -> 2020.08.09
git bisect good 7b162ee6e7fe8d7d05752b9af823f8a7175c2ecf
# bad: [7ae2a9461e4cda9872c11147f4819e8cf214c131] Merge pull request #96442 from sikmir/tegola
git bisect bad 7ae2a9461e4cda9872c11147f4819e8cf214c131
# good: [26525a7d1ddd0f57e16ae6065be96b1d79d3c87f] Merge remote-tracking branch 'origin/master' into haskell-updates.
git bisect good 26525a7d1ddd0f57e16ae6065be96b1d79d3c87f
# bad: [efb45f7638ca900575a5ee8da8de77f9ca87ae42] Merge master into staging-next
git bisect bad efb45f7638ca900575a5ee8da8de77f9ca87ae42
# good: [f964bf5991b2bed5009205c47a1a24e8475a95dd] kdav: expose it
git bisect good f964bf5991b2bed5009205c47a1a24e8475a95dd
# good: [48a84a4883e15190e26ad020eeec224747aeb890] kontact: add missing dependency
git bisect good 48a84a4883e15190e26ad020eeec224747aeb890
# good: [f061b8b64fdf6a2c6a31233734003bc2466c0049] rdma-core: 30.0 -> 31.0
git bisect good f061b8b64fdf6a2c6a31233734003bc2466c0049
# bad: [b730ef35f1e309a94b2261c49080fba3a8fc7e01] cmake: 3.18.1 -> 3.18.2
git bisect bad b730ef35f1e309a94b2261c49080fba3a8fc7e01
# good: [41c1d10407df3eca1e8671a4feab4a08ffaca827] khotkeys: broken on Qt < 5.14
git bisect good 41c1d10407df3eca1e8671a4feab4a08ffaca827
# bad: [6585998a92652dfa3d1f6086ce84c8512d11f02d] obinskit : use lib.getLib systemd instead of systemd.lib
git bisect bad 6585998a92652dfa3d1f6086ce84c8512d11f02d
# bad: [7361f6f25266e8bc104f9bafaec860e67ea45c65] nixos/boot: handle systemd-udevd being a symlink to udevadm
git bisect bad 7361f6f25266e8bc104f9bafaec860e67ea45c65
# good: [7e189c56a16382e1987a847b24bc34d8b957fd98] Merge staging-next into staging
git bisect good 7e189c56a16382e1987a847b24bc34d8b957fd98
# bad: [c81c10624c65927cd8008b71f878ce0b13829dab] gnupgMinimal: move to all-packages.nix, use from inside systemd
git bisect bad c81c10624c65927cd8008b71f878ce0b13829dab
# bad: [2865490dc23d240fad0dc3eeb7102d10bd259e3c] systemd: 245.7 -> 246
git bisect bad 2865490dc23d240fad0dc3eeb7102d10bd259e3c
# good: [b68bddfbda2092c5fde2c4cece2f4bcf0eb214a1] systemd: remove lib output
git bisect good b68bddfbda2092c5fde2c4cece2f4bcf0eb214a1
# first bad commit: [2865490dc23d240fad0dc3eeb7102d10bd259e3c] systemd: 245.7 -> 246
```
