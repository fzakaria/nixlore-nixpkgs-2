From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: fix type hint for send_chars
Date: Sat, 04 Jun 2022 04:24:03 +0000
Message-ID: <176182.c1146527613@nixpkgs.nixlore.dev>
In-Reply-To: <176182@nixpkgs.nixlore.dev>
References: <176182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176182#issuecomment-1146527613
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To prevent spamming this PR, let me edit posted comments to trigger new tests.

```
ofborg test nat.firewall networking.scripted.link installer.simpleProvided installer.separateBootFat networking.scripted.virtual printing keymap.azerty keymap.dvorak-programmer boot-stage1 installer.swraid keymap.neo nfs4.simple i3wm udisks2 networking.networkd.loopback containers-ip ecryptfs login installer.simpleLabels php.httpd zfs.installer predictable-interface-names.unpredictable predictable-interface-names.unpredictableNetworkd mutableUsers
ofborg test pantheon boot.biosCdrom boot.uefiUsb networking.networkd.static latestKernel.login networking.networkd.dhcpSimple networking.networkd.sit env switchTest hibernate predictable-interface-names.predictable gnome networking.networkd.bridge networking.networkd.privacy plasma5 systemd-networkd-ipv6-prefix-delegation lightdm installer.simple installer.btrfsSimple installer.btrfsSubvols sway networking.networkd.link networking.scripted.privacy
ofborg test nfs3.simple php.fpm fontconfig-default-fonts networking.scripted.bond nano keymap.dvorak installer.luksroot networking.scripted.bridge docker simple chromium networking.scripted.dhcpOneIf networking.networkd.bond php.pcre nat.standalone openssh networking.scripted.vlan ipv6 installer.separateBoot misc predictable-interface-names.predictableNetworkd networking.scripted.loopback keymap.colemak installer.btrfsSubvolDefault
ofborg test pam-oath-login shadow uptermd user-activation-scripts user-home-mode 
ofborg test login grub
ofborg test keymap.dvorak installer.luksroot networking.scripted.bridge docker simple chromium networking.scripted.dhcpOneIf networking.networkd.bond php.pcre nat.standalone openssh networking.scripted.vlan ipv6
ofborg test plasma5
ofborg test gnome gnome-xorg
ofborg test sway
```

(View the result in https://github.com/NixOS/nixpkgs/runs/6736247804)

*For what happened to the test results...*

- [`nixos.tests.grub.aarch64-linux` is failing on hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.grub.aarch64-linux)
- nfs3.simple fails with kernel >= 5.15 https://github.com/NixOS/nixpkgs/pull/152505#issuecomment-1005049314, https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.nfs3.simple.x86_64-linux
- I wrongly type `@ofborg test` as `@ofborg build` once.
- Not sure why plasma-workspace fails to build, I retriggered the plasma test, this is not related to this PR I think
- Quick update, for the plasma5 test on aarch64, it is caused by https://hydra.nixos.org/job/nixpkgs/trunk/libqalculate.aarch64-linux
- For the sway test, pushed 41cd411c03541663a59c95b1ecee598ee6d3d90c as a workaround /cc maintainer @primeos 


(Too lazy to do more digging, leave a comment if you find something wrong)
