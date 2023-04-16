From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT6 programs fail when using a custom keyboard layout
Date: Sun, 16 Apr 2023 21:55:24 +0000
Message-ID: <226484.c1510498373@nixpkgs.nixlore.dev>
In-Reply-To: <226484@nixpkgs.nixlore.dev>
References: <226484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226484#issuecomment-1510498373
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this on my machine, but the code causing this appears to be https://invent.kde.org/qt/qt/qtwebengine-chromium/-/blob/22fec96c83014753f8d4d709dad25902cafa1a75/chromium/ui/events/ozone/layout/xkb/xkb_keyboard_layout_engine.cc#L641 (we of course patch the path), which is (only?) called from https://invent.kde.org/qt/qt/qtwebengine-chromium/-/blob/22fec96c83014753f8d4d709dad25902cafa1a75/chromium/ui/events/ozone/layout/xkb/xkb_keyboard_layout_engine.cc#L700 (the `defined(PLATFORM_QT)` is not there in upstream chromium, so this is unreachable in chromium?).

I imagine the correct thing to do is replace the path with `getenv("XKB_CONFIG_ROOT")` if set when the legacy display server is used and just use `XKB_CONTEXT_NO_FLAGS` instead of `XKB_CONTEXT_NO_DEFAULT_INCLUDES` otherwise.  The reason why they remove the default includes is probably to match X's behaviour. X doesn't support xkb overlays (and doesn't care about `XKB_CONFIG_ROOT`, we just set the environment variable to the same directory we pass to X), it only reads the xkbmaps from a single directory, usually `/usr/share/X11/xkb`.

I'm not sure I want to know why chromium/qtwebengine reads keyboard layouts from disk.

Edit: I think also using `XKB_CONTEXT_NO_FLAGS` for X11 should also be fine since XKB_CONFIG_ROOT has higher precedence than the user and system xkb trees in `~/.config/xkb` and `/etc/xkb`  and definitely should contain the configured layout, so the thing I was worried about (libxkbcommon finding another file than X11) cannot happen unless the user manually changes the value of `XKB_CONFIG_ROOT` (but then the solution I suggested also wouldn't work).
