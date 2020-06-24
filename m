From: "jsravn" <jsravn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Wed, 24 Jun 2020 08:59:25 +0000
Message-ID: <91218.c648692893@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-648692893
X-GitHub-Login: jsravn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this in my sway config:
```
exec dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY SWAYSOCK DBUS_SESSION_BUS_ADDRESS
exec systemctl --user import-environment DISPLAY WAYLAND_DISPLAY SWAYSOCK DBUS_SESSION_BUS_ADDRESS
```
I don't think there is a way  around this - as DISPLAY won't exist until sway starts. Arguably sway itself should be exporting this but it is agnostic of systemd/dbus.

Also - any tips to run the test? I'm trying to run it within sway - I have kvm-intel enabled and libvirtd. The VM boots up but I can only access the ttys - the graphical tty7 just shows a black screen. No errors in the logs. I'm guessing I need some qemu setting...
