From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 20 Jan 2021 14:34:23 +0000
Message-ID: <100655.c763647150@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-763647150
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If normal NixOS isn't suitable for running an unmodified proprietary binary

I guess I made a bit of confusion with my comment. Patchelf is just the "cheap" way, that's not what is done with Steam, nor what I'm proposing we do. We are going to run Steam and pressure-vessel as they are distributed officially. Steam was already bwraped, as you suggested, an for pressure-vessel that's unneeded, so long as the changes I mentioned are applied, and we create a sysroot and set the environment in nix.

By the way, my system is almost done rebuilding for the last test, I think today I will be able to submit the patches for review.

> the graphics provider, it should be ignoring the standard environment variables

and

> Maybe we also need a way to populate that environment non-trivially

Maybe hard-code the typical search path in `/usr` when the provider is not `/`? If that's done, then all this would still work, because the part that handles these variables prepends the sysroot to the search path entries, and we can very easily make `(sysroot)/usr/share/vulkan/icd.d` and companions exist.

I can try making it work like this myself, if you wouldn't prefer to do so yourself.
