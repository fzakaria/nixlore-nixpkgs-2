From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Wed, 04 Sep 2024 17:39:39 +0000
Message-ID: <249364.c2329637443@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2329637443
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pitkling -- I have espanso running (including forms and the UI) under KDE Plasma / Wayland using just the `security.wrappers` (copied yours verbatim from [#328890 (comment)](https://github.com/NixOS/nixpkgs/pull/328890#issuecomment-2265028930)) and running `espanso worker` directly (instead of `espanso daemon` or `launcher`).
> 
> Can you try and see if you can confirm? […]

Indeed, launching the worker directly with the security wrapper should avoid all the problems I described before. I tried that myself when I first looked into this issue and basic functionality was there. However, I did not do any extensive testing.

I see two potential problems with this approach:
1. It seems to me (and I might be wrong here) that the `espanso worker` subcommand is an internal command and not intended for the end user. E.g., it is not documented under `espanso --help`. This means that the espanso team could remove/change/substitute/rename/… that subcommand any time, possibly breaking things without us noticing right away.
2. Maybe more severe: If I read the code correctly, running `espanso worker` manually will skip miscellaneous monitoring code. E.g., it seems [this code](https://github.com/espanso/espanso/blob/fd9a7dd4f2afccaeb61623286b1230c0df0c7033/espanso/src/cli/daemon/mod.rs#L266-L286) or [this code](https://github.com/espanso/espanso/blob/fd9a7dd4f2afccaeb61623286b1230c0df0c7033/espanso/src/cli/daemon/mod.rs#L139-L204) would never run. I don't know how important that code is, but it seems to do stuff like [automatically restarting the worker if the configuration changed](https://github.com/espanso/espanso/blob/fd9a7dd4f2afccaeb61623286b1230c0df0c7033/espanso/src/cli/daemon/mod.rs#L149) and such.

So even if it seems to work, we might easily be breaking some stuff without us noticing right away. Even if it works now, it might break future features if some internals change.
