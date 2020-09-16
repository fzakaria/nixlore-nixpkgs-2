From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre: build with py3 by default
Date: Wed, 16 Sep 2020 16:29:17 +0000
Message-ID: <97270.c693519566@nixpkgs.nixlore.dev>
In-Reply-To: <97270@nixpkgs.nixlore.dev>
References: <97270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97270#issuecomment-693519566
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can no longer use calibre without reverting 
3690d1d :

```
$ ebook-viewer 
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

Aborted (core dumped)
```

(Same error for both `py2` and `-py3`)

Repro: `nix-shell --pure -p calibre --command ebook-viewer`
