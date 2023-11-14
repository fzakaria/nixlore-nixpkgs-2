From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Tue, 14 Nov 2023 17:34:36 +0000
Message-ID: <249464.c1810771613@nixpkgs.nixlore.dev>
In-Reply-To: <249464@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#issuecomment-1810771613
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

weird, our `pcbnew` is a wrapper that explicitly sets `PYTHONPATH` to include our `wxPython` and then calls the actual binary
i'm assuming you're not on NixOS and have an ambient `wxPython` installed, and that that's causing an issue

try `nix-shell --pure -I nixpkgs=/path/to/your/nixpkgs/clone/with/these/changes -p kicad`, this should at least clear env vars that may be pointing to another `wxPython`
(though it's entirely possible `pcbnew` finds `wxPython` in an FHS path, dunno what to do about that)
also try launching `pcbnew` via the `kicad` main window
