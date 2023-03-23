From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Thu, 23 Mar 2023 09:41:59 +0000
Message-ID: <221229.c1480878836@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1480878836
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this PR, but it failed to start on Wayland:

```
Qt warning: Could not find the Qt platform plugin "wayland-egl" in "" 
Qt fatal: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vkkhrdisplay, vnc, xcb.
```

Forcing `QT_QPA_PLATFORM=xcb` worked, but I didn’t test it any further.

While it’s not that reliable, Wayland at least mostly works with `anki-bin`, so it should be supported in theory.

Is there an easy fix to make this work on Wayland? Otherwise it might be a good idea to at least set `QT_QPA_PLATFORM=xcb` in the wrapper to force Xwayland.

Anyway: Thank you very much for working on this, so we can finally have a recent Anki version built from source!
