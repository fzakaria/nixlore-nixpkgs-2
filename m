From: "aou" <aou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Thu, 15 Sep 2022 16:58:37 +0000
Message-ID: <165188.c1248369386@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1248369386
X-GitHub-Login: aou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I take it back, I see this in the logs:
```
Sep 15 09:54:00 nyx systemd-udevd[5220]: card0: Process '/nix/store/j9rc786ylq8cid4zgcn6idknilkbd4ax-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia0 c 195 0' failed with exit code 1.
Sep 15 09:54:01 nyx systemd-udevd[5220]: card0: Process '/nix/store/j9rc786ylq8cid4zgcn6idknilkbd4ax-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia0 c 195 0' failed with exit code 1.
Sep 15 09:54:01 nyx /nix/store/gsw9fym2hm8c12py3dxhpjz6n9xshn5q-gdm-42.0/libexec/gdm-x-session[3134]: (--) NVIDIA(GPU-0): Ancor Communications Inc ASUS PB278 (DFP-2): connected
Sep 15 09:54:01 nyx /nix/store/gsw9fym2hm8c12py3dxhpjz6n9xshn5q-gdm-42.0/libexec/gdm-x-session[3134]: (--) NVIDIA(GPU-0): Ancor Communications Inc ASUS PB278 (DFP-2): Internal TMDS
Sep 15 09:54:01 nyx /nix/store/gsw9fym2hm8c12py3dxhpjz6n9xshn5q-gdm-42.0/libexec/gdm-x-session[3134]: (--) NVIDIA(GPU-0): Ancor Communications Inc ASUS PB278 (DFP-2): 600.0 MHz maximum pixel clock
Sep 15 09:54:01 nyx /nix/store/gsw9fym2hm8c12py3dxhpjz6n9xshn5q-gdm-42.0/libexec/gdm-x-session[3134]: (--) NVIDIA(GPU-0):
Sep 15 09:54:01 nyx /nix/store/gsw9fym2hm8c12py3dxhpjz6n9xshn5q-gdm-42.0/libexec/gdm-x-session[3134]: (II) modeset(0): EDID vendor "AUO", prod id 27295
Sep 15 09:54:01 nyx /nix/store/gsw9fym2hm8c12py3dxhpjz6n9xshn5q-gdm-42.0/libexec/gdm-x-session[3134]: (II) modeset(0): Printing DDC gathered Modelines:
Sep 15 09:54:01 nyx /nix/store/gsw9fym2hm8c12py3dxhpjz6n9xshn5q-gdm-42.0/libexec/gdm-x-session[3134]: (II) modeset(0): Modeline "2560x1600"x0.0  276.60  2560 2608 2640 2720  1600 1610 1620 1694 -hsync -vsync (101.7 kHz eP)
Sep 15 09:54:01 nyx /nix/store/gsw9fym2hm8c12py3dxhpjz6n9xshn5q-gdm-42.0/libexec/gdm-x-session[3134]: (II) modeset(0): Modeline "2560x1600"x0.0  221.28  2560 2608 2640 2720  1600 1610 1620 1694 -hsync -vsync (81.4 kHz e)
```
I'm guessing that the nvidia driver does see the monitor being plugged in. Also guessing that I'm missing something obvious, but taking a look at the source in the PR I don't see what else to enable to test.

xrandr shows HDMI-1 disconnected, but NVIDIA-G0 does show up as a sink provider:
```
Providers: number : 2
Provider 0: id: 0x49 cap: 0xf, Source Output, Sink Output, Source Offload, Sink Offload crtcs: 4 outputs: 6 associated providers: 0 name:modesetting
Provider 1: id: 0x256 cap: 0x2, Sink Output crtcs: 4 outputs: 5 associated providers: 0 name:NVIDIA-G0
```
