From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_xorg.xorgserver:_1.20.14_=E2=86=92_21.1.7?=
Date: Tue, 20 Dec 2022 08:17:09 +0000
Message-ID: <206805.c1358986274@nixpkgs.nixlore.dev>
In-Reply-To: <206805@nixpkgs.nixlore.dev>
References: <206805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206805#issuecomment-1358986274
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I've attached them.

Looks like the bad configuration is missing importing some modules that looks like driver config? Maybe it's an issue in nixpkgs?
```patch
1,19d0
< Section "Files"
<
<   FontPath "/nix/store/4hlwha4gl6n5h9mw3h6xvvqn5f4y53sj-unifont-15.0.01/share/fonts"
<   FontPath "/nix/store/nk1ja8pbmaibxvavbbgflgn0884cqd0i-font-cursor-misc-1.0.3/lib/X11/fonts/misc"
<   FontPath "/nix/store/n8ylawwf9pg38v8sgdn8wd3i8dsnx2nh-font-misc-misc-1.1.2/lib/X11/fonts/misc"
<   FontPath "/nix/store/2izw3bigm5g0vsx0rq3mmrbii389p84i-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi"
<   FontPath "/nix/store/0mpcys11x9a5ayahv6idh2mqxxhz5652-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi"
<   ModulePath "/nix/store/52b3q5ysi4gn116fch9if766rl2b392f-xf86-video-amdgpu-21.0.0/lib/xorg/modules/drivers"
<   ModulePath "/nix/store/p1dp105wddz3zsw3d2zdvi64pbfvv833-xf86-video-ati-5eba006e4129e8015b822f9e1d2f1e613e252cda/lib/xorg/modules/drivers"
<   ModulePath "/nix/store/vrhl14i29c36b23hqshkg1gg5ivc0gbp-xf86-video-nouveau-3ee7cbca8f9144a3bb5be7f71ce70558f548d268/lib/xorg/modules/drivers"
<   ModulePath "/nix/store/7hli12a0wl78ifxsb6gpplwz8q7k7hif-xf86-video-fbdev-0.5.0/lib/xorg/modules/drivers"
<   ModulePath "/nix/store/0xm0zaa6sa8b2k4sbcy6kzwk2a31yf9h-xorg-server-1.20.14/lib/xorg/modules"
<   ModulePath "/nix/store/0xm0zaa6sa8b2k4sbcy6kzwk2a31yf9h-xorg-server-1.20.14/lib/xorg/modules/drivers"
<   ModulePath "/nix/store/0xm0zaa6sa8b2k4sbcy6kzwk2a31yf9h-xorg-server-1.20.14/lib/xorg/modules/extensions"
<   ModulePath "/nix/store/kai7zafpiyyx20lip01s8517kvmj851c-xf86-input-evdev-2.10.6/lib/xorg/modules/input"
<   ModulePath "/nix/store/s6zg7cyynhjm3agv63jkp3wf634yr34l-xf86-input-libinput-1.2.0/lib/xorg/modules/input"
<
< EndSection
<
219d199
<

```
[xserver-bad.txt](https://github.com/NixOS/nixpkgs/files/10266561/xserver-bad.txt)
[xserver-good.txt](https://github.com/NixOS/nixpkgs/files/10266562/xserver-good.txt)
