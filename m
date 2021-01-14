From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Thu, 14 Jan 2021 21:24:12 +0000
Message-ID: <91218.c760485592@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-760485592
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, after a long debugging session, things are getting weird but somehow work ...

What I had to do:

1. Add the following lines to my sway/config
```
exec dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY SWAYSOCK DBUS_SESSION_BUS_ADDRESS
exec systemctl --user import-environment DISPLAY WAYLAND_DISPLAY SWAYSOCK DBUS_SESSION_BUS_ADDRESS
```
2. Manually enable the pipewire user service (I don't know why)
```
systemctl --user enable pipewire
```
3. Reboot
4. Kill the xdg-desktop-portal service
```
systemctl --user stop xdg-desktop-portal
```
5. Manually start all 3 xdg-desktop-portal service
```
/nix/store/9bj2y7s0i6pncrh8ijkllyiyrz8yfbqq-xdg-desktop-portal-1.8.0/libexec> ./xdg-desktop-portal -v -r
/nix/store/sx9xfqxic42q2d61k3hk8f7d6ylrgx8v-xdg-desktop-portal-gtk-1.8.0/libexec> ./xdg-desktop-portal-gtk --replace --verbose
/nix/store/fxhs00lfclai4p40xgslm8gm2b10w3dy-xdg-desktop-portal-wlr-0.1.0/libexec> ./xdg-desktop-portal-wlr -l DEBUG -o DP-2
```
And now screen sharing ... works?
And: After I did all this, the font rendering for NEW windows seems to be fixed. I don't understand why. Something is really really wrong and this is not the nix way of doing stuff.
