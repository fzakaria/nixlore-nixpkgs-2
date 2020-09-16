From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maestral-qt and others: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
Date: Wed, 16 Sep 2020 11:55:25 +0000
Message-ID: <98067.c693356552@nixpkgs.nixlore.dev>
In-Reply-To: <98067@nixpkgs.nixlore.dev>
References: <98067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98067#issuecomment-693356552
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ksshaskpass` and `wireshark-qt` fail in a similar fashion, failing to find the "xcb" plugin.

```
qt.qpa.xcb: could not connect to display 
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-org.kde.kwin.qpa, wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

error: /nix/store/b5vw4szbxb95n6v7cf1rjhp36jbfvvlx-ksshaskpass-5.17.5/bin/ksshaskpass died of signal 6
error: unable to read askpass response from '/nix/store/b5vw4szbxb95n6v7cf1rjhp36jbfvvlx-ksshaskpass-5.17.5/bin/ksshaskpass'
```

But this even happens in release-20.03 while the bisected commit is only part of unstable, so not sure whether this is the same bug.
