From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong and not configurable fontpath in `xwayland` used by `gdm`
Date: Thu, 17 Mar 2022 20:12:31 +0000
Message-ID: <155044.c1071350504@nixpkgs.nixlore.dev>
In-Reply-To: <155044@nixpkgs.nixlore.dev>
References: <155044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155044#issuecomment-1071350504
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've figured out the root cause of the problem. Here the steps to check it:
* I add the `ghostscript` fonts to my NixOS system with
```
  services.xserver.fontPath = "${pkgs.xorg.fontcursormisc},${pkgs.xorg.fontbhlucidatypewriter100dpi},${pkgs.xorg.fontbhlucidatypewriter75dpi},${pkgs.xorg.fontadobe100dpi},${pkgs.xorg.fontbh100dpi},${pkgs.xorg.fontbh75dpi},${pkgs.xorg.fontbhttf},${pkgs.xorg.fontbhtype1},${pkgs.ghostscript}/share/ghostscript/fonts";
```
or
```
services.xserver.filesSection = ''
  FontPath "${pkgs.ghostscript}/share/ghostscript/fonts"
  '';
```
* I instantiate the system with the new config.
* The system builds a new `display-manager.service`. I check it with `systemctl show display-manager.service` and see the following entnry
```
Environment="GDM_X_SERVER_EXTRA_ARGS=-config /nix/store/3ywbndfmhgbxm2m2fh765i91whgb4amd-xserver.conf -xkbdir /nix/store/xkzx802ylxms6iqxgwnnj53k4sg13f42-xkeyboard-config-2.33/etc/X11/x...
```
* I check the config file used there and see the `FontPath` as expected
```
Section "Files"
FontPath "/nix/store/rw0rmzjr1cwank8xjvz3rwgrj9zw7d6r-font-cursor-misc-1.0.3,/nix/store/74ljwk0a811cdmg7lahkqjjrdxwk1vkm-font-bh-lucidatypewriter-100dpi-1.0.3,/nix/store/9p4lkdq9jycjqk615radqfl66ma3j7xs-font-bh-lucidatypewriter-75dpi-1.0.3,/nix/store/yxv39ryka91mjcrvd15bb67j21q7087b-font-adobe-100dpi-1.0.3,/nix/store/9kn73xxda5wyx8d8y4fy3ggnkn7yvyb9-font-bh-100dpi-1.0.3,/nix/store/lxh0012hzi80gmih8c4qifj9zxrkzfzz-font-bh-75dpi-1.0.3,/nix/store/kwglka4is1kwq7z9wmx7rn2cjw56w4sk-font-bh-ttf-1.0.3,/nix/store/7c8s50jgjxjk6wk7ihjhci0rh1b5qklx-font-bh-type1-1.0.3,/nix/store/2j9xdallda9l7g3923yhn7qlfy1k703g-ghostscript-9.53.3/share/ghostscript/fonts"
...
```
* I restart the service `systemctl restart display-manager.service` (I also tried rebooting). However, the config is not used by the xserver. In fact `xset -q` gives
```
Font Path:
  built-ins
...
```
and `xfig` text doesn't work as it should.
* I now add the path manually with
```
xset fp+ /nix/store/2j9xdallda9l7g3923yhn7qlfy1k703g-ghostscript-9.53.3/share/ghostscript/fonts
xset fp rehash
```
and check it with `xset -q`
```
Font Path:
  built-ins,/nix/store/2j9xdallda9l7g3923yhn7qlfy1k703g-ghostscript-9.53.3/share/ghostscript/fonts
```
* Now `xfig` text scales as expected!

In conclusion the xserver configuration passed trough the `display-manager.service` is ignored! So the problem is not with `xfig`, but with the xserver `systemd` configuration.
