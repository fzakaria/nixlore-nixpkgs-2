From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: 1.7.2 -> 1.8.0
Date: Sun, 27 Sep 2020 14:49:39 +0000
Message-ID: <98909.c699644894@nixpkgs.nixlore.dev>
In-Reply-To: <98909@nixpkgs.nixlore.dev>
References: <98909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98909#issuecomment-699644894
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of my test fixes were merged upstream but they do not seem to be sufficient. From the logs:

```
machine # ** (/nix/store/n1njchfsjpjgvxfw0b2rn868vf8yd7s2-xdg-desktop-portal-1.8.0/libexec/xdg-desktop-portal:728): WARNING **: 04:24:22.005: Failed connect to PipeWire: Couldn't connect to PipeWire
```

```
machine # ** (/nix/store/n1njchfsjpjgvxfw0b2rn868vf8yd7s2-xdg-desktop-portal-1.8.0/libexec/xdg-desktop-portal:728): WARNING **: 04:24:22.193: Failed to create wallpaper proxy: Error calling StartServiceByName for org.freedesktop.impl.portal.Test: The connection is closed
machine #
machine # [   19.769864] nscd[814]: 814 monitoring file `/etc/services` (6)
machine # ** (/nix/store/n1njchfsjpjgvxfw0b2rn868vf8yd7s2-xdg-desktop-portal-1.8.0/libexec/xdg-desktop-portal:728): WARNING **: 04:24:22.244: No skeleton to export
machine #
machine # [   19.793018] gnome-desktop-testing-runner
machine # (/nix/store/n1njchfsjpjgvxfw0b2rn868vf8yd7s2-xdg-desktop-portal-1.8.0/libexec/xdg-desktop-portal:728): GLib-GIO-CRITICAL **: 04:24:22.273: Error while sending AddMatch() message: The connection is closed
machine # [639]: FAIL: xdg-desktop-portal/test-portals.test (Child process killed by signal 5)
```

```
machine # (/nix/store/v3h6lv8khqg876q8rf3razcpkvf9vbbv-xdg-desktop-portal-1.8.0-installedTests/libexec/installed-tests/xdg-desktop-portal/test-portals:682): xdg-desktop-portal-ERROR **: 04:24:21.178: Failed to launch xdg-desktop-portal
machine # [   19.006317] traps: test-portals[682] trap int3 ip:7fc0a233e3f5 sp:7ffd615607e0 error:0 in libglib-2.0.so.0.6400.5[7fc0a2304000+81000]
```
