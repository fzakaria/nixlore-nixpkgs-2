From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Notifications and other popups are treated like "normal" windows on Plasma Wayland
Date: Mon, 27 Sep 2021 20:40:26 +0000
Message-ID: <118650.c928258165@nixpkgs.nixlore.dev>
In-Reply-To: <118650@nixpkgs.nixlore.dev>
References: <118650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118650#issuecomment-928258165
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>
> I agree with that qt wrapping is a mess, but i see the better story with qt plugins much as something like:
>
>     * Patch qt to load plugins from something like `/run/current-system/<current derivation hash>/` (I.e `/nix/store/aabbcc-kwindowsystem` would load plugins from `/run/current-system/aabbcc-kwindowsystem`)
>
>     * Add nixos module to define plugin directories:

Breaks on non-NixOS systems, user profiles or `nix-shell`.

> This way it would be explicit, and pure enough to not break things with errorously loaded plugins

The way I implemented in that old PR was pure from the inputs of a given derivation, *while still staying compatible* with the less pure automatic loading of plugins from profile directories *that is already in use*.

*Though this discussion should probably be had elsewhere than this specific issue...* Sorry for starting to roll the ball about that in the wrong location :).
