From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: bubblewrap and disable gamemodeSupport by default
Date: Sun, 25 Jun 2023 21:10:07 +0000
Message-ID: <236655.r1497192011@nixpkgs.nixlore.dev>
In-Reply-To: <236655@nixpkgs.nixlore.dev>
References: <236655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236655#pullrequestreview-1497192011
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

hi! sorry for taking so long on my review, been a little busy

running this with xorg on gnome, i get the following error:

```
Authorization required, but no authorization protocol specified
qt.qpa.xcb: could not connect to display :0
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, eglfs, linuxfb, minimal, minimalegl, offscreen, vkkhrdisplay, vnc, xcb.
```

i thought something might have been going on in `wrapperPreExec`, but applying `set -x` shows that it's definitely being added to the args (see below). i'm not very familiar with handling bwrap itself, so i sadly can't be much help here :(
![image](https://github.com/NixOS/nixpkgs/assets/48872998/346e5779-188e-44bb-b8f4-47f02d3bc8c5)
