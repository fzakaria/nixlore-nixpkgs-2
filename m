From: "loafofpiecrust" <loafofpiecrust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create a graphical configuration module which is enabled when wayland and or xserver is enabled
Date: Thu, 30 Sep 2021 07:48:45 +0000
Message-ID: <139984.c930957961@nixpkgs.nixlore.dev>
In-Reply-To: <139984@nixpkgs.nixlore.dev>
References: <139984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139984#issuecomment-930957961
X-GitHub-Login: loafofpiecrust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been thinking about this as I consolidate my setup under Wayland. Maybe we need a new top-level option. What comes to mind for me is `session`. Here are a few options that could live there:
- `session.graphical.enable` : Whether or not graphical sessions (like Wayland or xserver) are enabled.
- `session.graphical.desktopManager`, `session.graphical.windowManager`, which used to live under `services.xserver`.
- `session.graphical.xserver` : remainder of `services.xserver`
- `session.displayManager` : Move `services.xserver.displayManager` options here since DMs can generally support xserver, wayland, or terminal sessions. Then, for example, greetd can live under `session.displayManager.greetd` instead of `services.greetd` and can be mutually exclusive with LightDM, SDDM, etc.
