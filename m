From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium - NVIDIA - unable to use hardware acceleration on X11.
Date: Mon, 20 Feb 2023 09:51:57 +0000
Message-ID: <209101.c1436654808@nixpkgs.nixlore.dev>
In-Reply-To: <209101@nixpkgs.nixlore.dev>
References: <209101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209101#issuecomment-1436654808
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting, I'll check later this evening as I must add that while on wayland I can see proper hardware acceleration, after a while the chrome window content starts flickering/glitching a lot. This behavior is not ovserved on firefox or any other app.

Flickering with NVIDIA on a wl-roots based WMs can be workaround with a simple patch until NVIDIA fixes their drivers:
https://github.com/hyprwm/Hyprland/blob/main/nix/wlroots.nix#L57
```
substituteInPlace render/gles2/renderer.c --replace "glFlush();" "glFinish();"
```
Here's a few other tricks to get a better experience on Wayland: https://wiki.hyprland.org/Nvidia/
