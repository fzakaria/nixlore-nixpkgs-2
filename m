From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 42: gnome-online-accounts fails to load any webkit view after upgrade
Date: Mon, 25 Apr 2022 06:03:13 +0000
Message-ID: <169201.c1108110666@nixpkgs.nixlore.dev>
In-Reply-To: <169201@nixpkgs.nixlore.dev>
References: <169201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169201#issuecomment-1108110666
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Roughly same issue here on unstable with Wayland on Intel, and I noticed I get the same `bwrap` error for `epiphany` and `tangram` (which I maintain and was trying to update and get working). Maybe this is a separate issue and I'm in the wrong place, but `epiphany` basically doesn't work at all, it just won't even start to display a site.

`WEBKIT_DISABLE_COMPOSITING_MODE=1 WEBKIT_FORCE_SANDBOX=0 epiphany` makes it almost work. As mentioned, I can go to google.com, but going to the sign in page crashes it.

```
EGLDisplay Initialization failed: EGL_NOT_INITIALIZED
Cannot create EGL context: invalid display (last error: EGL_SUCCESS)

(epiphany:80918): epiphany-WARNING **: 22:54:53.337: Web process crashed
EGLDisplay Initialization failed: EGL_NOT_INITIALIZED
```

I tried running `G_DEBUG='fatal-warnings,fatal-criticals' epiphany` and got it to crash, but despite `enableDebugInfo = true` I see `(No debugging symbols found in /nix/store/q7nk9101vp57g31hl8bh8inz3k7d01pi-epiphany-42.2/bin/.epiphany-wrapped)` in the output.
