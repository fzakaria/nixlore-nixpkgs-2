From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: init at 3.11.33-jupiter-3.3-2
Date: Mon, 18 Jul 2022 14:32:25 +0000
Message-ID: <181788.c1187575205@nixpkgs.nixlore.dev>
In-Reply-To: <181788@nixpkgs.nixlore.dev>
References: <181788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181788#issuecomment-1187575205
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, touch is because when running embedded (e.g. under X11 or Wayland) it relies on SDL's fallback touch input machinery, which will resolve to click events, but don't work correctly for e.g. Steam's interface. The touch events are broken way earlier than any of the wayland/x11 components that gamescope launches.

I have an almost-working bodge that proves all of that.
