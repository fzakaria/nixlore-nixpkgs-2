From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtual devices created in pipewire do not show up as audio inputs in qtwebengine-based browsers
Date: Wed, 26 Oct 2022 17:38:07 +0000
Message-ID: <197728.c1292385600@nixpkgs.nixlore.dev>
In-Reply-To: <197728@nixpkgs.nixlore.dev>
References: <197728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197728#issuecomment-1292385600
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should, I think it's safe to say qtwebengine is pretty much maintained for qutebrowser alone. I don't use pipewire/pulse but I think @nrdxp does.

I do use pipewire, but not virtual audio devices. Have you ensured that you have xdg-desktop-portal-wlr setup correctly?
I have to run this sequence of commands in order to get screensharing to work, for example:
```
systemctl --user stop xdg-'*'.service pipewire'*'.service wireplumber.service
dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP
systemctl --user start wireplumber
```
Where `XDG_CURRENT_DESKTOP` is set to `wlroots`

Of course, if you are not using wayland then you'd want `DISPLAY` instead of `WAYLAND_DISPLAY`
