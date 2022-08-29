From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p3x-onenote: 2020.10.111 -> 2022.4.127
Date: Mon, 29 Aug 2022 10:49:30 +0000
Message-ID: <177228.r1088451153@nixpkgs.nixlore.dev>
In-Reply-To: <177228@nixpkgs.nixlore.dev>
References: <177228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177228#pullrequestreview-1088451153
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you're not building anything, `stdenvNoCC` saves downloading unnecessary extras during review.

The app doesn't start up correctly for me however. I've got a black window and the following errors in the console:
```
Gtk-Message: 20:44:29.450: Failed to load module "colorreload-gtk-module"
```
```
[2:0829/204429.505035:ERROR:platform_font_skia.cc(246)] Could not find any font: Noto Sans, sans. Falling back to the default
```
```
Error sending from webFrameMain:  Error: Render frame was disposed before WebFrameMain could be accessed
    at n.send (node:electron/js2c/browser_init:165:417)
    at b.send (node:electron/js2c/browser_init:161:2494)
    at BrowserWindow.<anonymous> (/nix/store/1ydwylim95ny60h2gmgq4vg8c1l2w343-p3x-onenote-2022.4.127-extracted/resources/app.asar/src/electron/main/create/window/onenote.js:66:55)
    at BrowserWindow.emit (node:events:538:35)
[29:0829/204434.537527:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 1 times!
```
Don't know if any are related to the broken display?
I'm using `github:guibou/nixGL#nixGLIntel` to get the gl environment prepared.
