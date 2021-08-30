From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium seems blurry since 81 -> 83 update
Date: Mon, 30 Aug 2021 09:58:34 +0000
Message-ID: <89512.c908209232@nixpkgs.nixlore.dev>
In-Reply-To: <89512@nixpkgs.nixlore.dev>
References: <89512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89512#issuecomment-908209232
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar issue, except in my case all text in chrome is _too small_:
```
window.devicePixelRatio
0.828125
```
```
❯ nix-shell -p xorg.xdpyinfo --command xdpyinfo | grep -B2 resolution
screen #0:
  dimensions:    3840x1080 pixels (1204x343 millimeters)
  resolution:    81x80 dots per inch
```
using i3wm, not setting the dpi manually anywhere. I am using 2× 27" 1080p screens, so that probably is _technically correct_, but not what I want. I'll set the DPI manually, then.

EDIT: Yup, that fixes it! :eyeglasses: _Sooo_ much better.
EDIT 2: This fixes it for Electron apps, too, such as VSCode, Slack, etc.
