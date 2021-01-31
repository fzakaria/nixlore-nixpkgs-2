From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evolution, epiphany: Webkitgtk bubblewrapper crashes when LD_LIBRARY path points into /run/current-system/** (the case on a pipewire system with jack emulation)
Date: Sun, 31 Jan 2021 15:59:54 +0000
Message-ID: <110468.c770404171@nixpkgs.nixlore.dev>
In-Reply-To: <110468@nixpkgs.nixlore.dev>
References: <110468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110468#issuecomment-770404171
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos pipewire module sets `LD_LIBRARY_PATH` to `/run/current-system/sw/lib/pipewire` if `cfg.jack.enable` is enabled, this is parsed by the webkitgtk [bubblewrap launcher](https://github.com/WebKit/WebKit/blob/88278b55563e5ccdc0b3419c6c391c3becc19e40/Source/WebKit/UIProcess/Launcher/glib/BubblewrapLauncher.cpp#L768), which tries to bind this path. However this bind fails, crashes the bubblewrapper and webkitgtk fails to start. Unsetting `LD_LIBRARY_PATH` lets me use evolution with pipewire only.
