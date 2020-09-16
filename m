From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 71766 Viber hash mismatch in fixed-output derivation
Date: Wed, 16 Sep 2020 17:47:32 +0000
Message-ID: <96465.c693560820@nixpkgs.nixlore.dev>
In-Reply-To: <96465@nixpkgs.nixlore.dev>
References: <96465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96465#issuecomment-693560820
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't work on wayland:

```
qt.qpa.plugin: Could not load the Qt platform plugin "wayland" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, webgl, xcb.

[1]    6951 abort (core dumped)  /nix/store/60yysqy26gycb65pp3dki7lvmzw17qjj-viber-13.5.0.64/bin/viber
```

Forcing `QT_QPA_PLATFORM=xcb` doesn't help.
