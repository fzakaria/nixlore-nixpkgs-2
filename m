From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox, thunderbird, librewolf: Enable wayland support by default
Date: Wed, 16 Nov 2022 23:34:53 +0000
Message-ID: <201359.c1317821607@nixpkgs.nixlore.dev>
In-Reply-To: <201359@nixpkgs.nixlore.dev>
References: <201359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201359#issuecomment-1317821607
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The basic change here is that nobody will use XWayland by default anymore. Nobody will be able to pick the wrong firefox package anymore. XWayland is most certainly the variant that gets the least maintenance at this point. Accessibility features like the onscreen keyboard don't seem to work under XWayland.

I think keeping a `firefox-x11` variant around is pretty much pointless, when Firefox with Wayland enabled will gracefully fallback to X11 when the session is based on X11. There is also the possibility to force the usage of X11 by overriding `MOZ_ENABLE_WAYLAND` as outlined by @ajs124.

We're not the first distro to enable Wayland by default, Ubuntu went first.

I do not expect any licensing issue with this.
