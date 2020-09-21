From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "/dev/fd/62: No such file or directory" in init script on nixos-unstable(-small)
Date: Mon, 21 Sep 2020 06:27:57 +0000
Message-ID: <97383.c695925856@nixpkgs.nixlore.dev>
In-Reply-To: <97383@nixpkgs.nixlore.dev>
References: <97383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97383#issuecomment-695925856
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I attempted to bisect this, but due to build failures (and the size of some builds) I was unable to pinpoint. However, I've now set up a packet.net machine that I can use for those huge builds, and will try to go further sometime soon. For anybody interested, below is my `git bisect log` (`git bisect bad 0a64ff8152b46d691a0a087598a489c49752d142` and `git bisect good 27ff76db67ed179a7b52239c28408b6a47f75066`):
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
# skip: [40d2968ebf3b2b4c547caaa776b6eb875e1e5f83] Merge pull request #94354 from flokli/systemd-246
git bisect skip 40d2968ebf3b2b4c547caaa776b6eb875e1e5f83
# skip: [3829a407936b07318f18660d7a9409539a22ffa8] libseccomp: format with nixpkgs-fmt
git bisect skip 3829a407936b07318f18660d7a9409539a22ffa8
# skip: [e1322161949140588529f9996e5fde0e50b6fb96] libpipeline: 1.5.1 -> 1.5.3
git bisect skip e1322161949140588529f9996e5fde0e50b6fb96
# skip: [05a61fc30a2046a5c671feb602cfdc33314dcbc3] filebeat7: use lib.getLib systemd instead of systemd.lib
git bisect skip 05a61fc30a2046a5c671feb602cfdc33314dcbc3
# skip: [2f9d71906197789b75e28e5350ad4d62a4026344] nixos/systemd: remove mymachines nss module from passwd: and group: lines
git bisect skip 2f9d71906197789b75e28e5350ad4d62a4026344
# skip: [2d41f0f3f01f88925fc51907ee951d69eac21005] nixpart_0_4: use lib.getLib systemd instead of systemd.lib
git bisect skip 2d41f0f3f01f88925fc51907ee951d69eac21005
# good: [f964bf5991b2bed5009205c47a1a24e8475a95dd] kdav: expose it
git bisect good f964bf5991b2bed5009205c47a1a24e8475a95dd
# skip: [ee483145d054ff8bd225680bc8fc2d472095839b] keybase: use lib.getLib udev instead of udev.lib
git bisect skip ee483145d054ff8bd225680bc8fc2d472095839b
# good: [48a84a4883e15190e26ad020eeec224747aeb890] kontact: add missing dependency
git bisect good 48a84a4883e15190e26ad020eeec224747aeb890
# skip: [67ad63c82d43e217764c588e55b0c8f57fd8c301] wavebox: use lib.getLib udev instead of udev.lib
git bisect skip 67ad63c82d43e217764c588e55b0c8f57fd8c301
# skip: [24126d3cab10411188c21c3c152b7d21305497e1] teams: use lib.getLib systemd instead of systemd.lib
git bisect skip 24126d3cab10411188c21c3c152b7d21305497e1
# skip: [f77b81df26bd5732d0c3725185b2071a24732f64] mailspring: use lib.getLib udev instead of udev.lib
git bisect skip f77b81df26bd5732d0c3725185b2071a24732f64
# skip: [7f76840034ad578e3ebf3af0952526cf0d1c51af] Merge pull request #96172 from saschagrunert/libseccomp
git bisect skip 7f76840034ad578e3ebf3af0952526cf0d1c51af
# skip: [05a5afc979da46fc45fd8aedfa32be8590079367] termius: use lib.getLib udev instead of udev.lib
git bisect skip 05a5afc979da46fc45fd8aedfa32be8590079367
# skip: [a2998bff524e92fd02669742d8eb47d5fd3d571b] citrix-workspace: use lib.getLib systemd instead of systemd.lib
git bisect skip a2998bff524e92fd02669742d8eb47d5fd3d571b
# good: [f061b8b64fdf6a2c6a31233734003bc2466c0049] rdma-core: 30.0 -> 31.0
git bisect good f061b8b64fdf6a2c6a31233734003bc2466c0049
# skip: [8b5deb080d3481907ec4faee52d50d300a1a5b24] python3.pkgs.pyudev: use lib.getLib systemd instead of systemd.lib
git bisect skip 8b5deb080d3481907ec4faee52d50d300a1a5b24
# skip: [459c60dda2406d2207d2afd90f210ffc87efde54] gcc: fix building darwin->linux cross compiler
git bisect skip 459c60dda2406d2207d2afd90f210ffc87efde54
# skip: [9fb8e4a765493be94e8cd9a1f252ef53a44cccab] nwjs: use lib.getLib systemd instead of systemd.lib
git bisect skip 9fb8e4a765493be94e8cd9a1f252ef53a44cccab
# bad: [b730ef35f1e309a94b2261c49080fba3a8fc7e01] cmake: 3.18.1 -> 3.18.2
git bisect bad b730ef35f1e309a94b2261c49080fba3a8fc7e01
# skip: [5cf44f4edad7f2d13f308181a6288fb91d30fd4d] vk-messenger: use lib.getLib udev instead of udev.lib
git bisect skip 5cf44f4edad7f2d13f308181a6288fb91d30fd4d
# skip: [8ccbb4747e9ea0e8c05730d512f1ba36a6cd427a] filebeat6: use lib.getLib systemd instead of systemd.lib
git bisect skip 8ccbb4747e9ea0e8c05730d512f1ba36a6cd427a
# skip: [0b8312660aaa34cc87bdf5e3776bcaf4c5ba3c59] gcc10: fix building darwin->linux cross compiler
git bisect skip 0b8312660aaa34cc87bdf5e3776bcaf4c5ba3c59
# skip: [e5a0c1cec1cf4e60ad5938b172a0e006a20b6cb1] postfix-exporter: use lib.getLib systemd instead of systemd.lib
git bisect skip e5a0c1cec1cf4e60ad5938b172a0e006a20b6cb1
# skip: [25ac498482621dec5ed6f551dc1436bdc4812de8] Merge pull request #96404 from matthewbauer/gcc-cross
git bisect skip 25ac498482621dec5ed6f551dc1436bdc4812de8
# skip: [618e273861f7eda1f04fd8909cbe066e75556070] nixosTests.systemd: disable RuntimeWatchdogUSec=30s assertion
git bisect skip 618e273861f7eda1f04fd8909cbe066e75556070
# good: [41c1d10407df3eca1e8671a4feab4a08ffaca827] khotkeys: broken on Qt < 5.14
git bisect good 41c1d10407df3eca1e8671a4feab4a08ffaca827
# skip: [db75a25d81cabdef5deb748ff935f3fbcb3c8b3a] bluejeans: use lib.getLib udev instead of udev.lib
git bisect skip db75a25d81cabdef5deb748ff935f3fbcb3c8b3a
# skip: [d6f3b96a5d99b93ed07509c7c50f168348ed6762] datadog-agent: use lib.getLib systemd instead of systemd.lib
git bisect skip d6f3b96a5d99b93ed07509c7c50f168348ed6762
# bad: [6585998a92652dfa3d1f6086ce84c8512d11f02d] obinskit : use lib.getLib systemd instead of systemd.lib
git bisect bad 6585998a92652dfa3d1f6086ce84c8512d11f02d
# skip: [4f7636dafc0e69f36765bd0cd4e62238407a343f] nixos/systemd: don't try to install systemd-initctl.{service,socket}
git bisect skip 4f7636dafc0e69f36765bd0cd4e62238407a343f
# bad: [7361f6f25266e8bc104f9bafaec860e67ea45c65] nixos/boot: handle systemd-udevd being a symlink to udevadm
git bisect bad 7361f6f25266e8bc104f9bafaec860e67ea45c65
# skip: [38044aac5915e9fb0931ae76b27e73695e52a3de] systemd: use tags as rev, update comment explaining updating workflow.
git bisect skip 38044aac5915e9fb0931ae76b27e73695e52a3de
# skip: [c81c10624c65927cd8008b71f878ce0b13829dab] gnupgMinimal: move to all-packages.nix, use from inside systemd
git bisect skip c81c10624c65927cd8008b71f878ce0b13829dab
# skip: [2865490dc23d240fad0dc3eeb7102d10bd259e3c] systemd: 245.7 -> 246
git bisect skip 2865490dc23d240fad0dc3eeb7102d10bd259e3c
# skip: [b68bddfbda2092c5fde2c4cece2f4bcf0eb214a1] systemd: remove lib output
git bisect skip b68bddfbda2092c5fde2c4cece2f4bcf0eb214a1
# only skipped commits left to test
# possible first bad commit: [7361f6f25266e8bc104f9bafaec860e67ea45c65] nixos/boot: handle systemd-udevd being a symlink to udevadm
# possible first bad commit: [4f7636dafc0e69f36765bd0cd4e62238407a343f] nixos/systemd: don't try to install systemd-initctl.{service,socket}
# possible first bad commit: [2f9d71906197789b75e28e5350ad4d62a4026344] nixos/systemd: remove mymachines nss module from passwd: and group: lines
# possible first bad commit: [38044aac5915e9fb0931ae76b27e73695e52a3de] systemd: use tags as rev, update comment explaining updating workflow.
# possible first bad commit: [c81c10624c65927cd8008b71f878ce0b13829dab] gnupgMinimal: move to all-packages.nix, use from inside systemd
# possible first bad commit: [2865490dc23d240fad0dc3eeb7102d10bd259e3c] systemd: 245.7 -> 246
# possible first bad commit: [b68bddfbda2092c5fde2c4cece2f4bcf0eb214a1] systemd: remove lib output
```
