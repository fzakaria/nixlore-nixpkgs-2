From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Thu, 16 Nov 2023 19:57:30 +0000
Message-ID: <254405.c1815222256@nixpkgs.nixlore.dev>
In-Reply-To: <254405@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#issuecomment-1815222256
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I really don't like that this further increases the entropy around what `nixpkgs` is. Specifically
>
>     * it is not equal to `pkgs` used in NixOS, because of `nixpkgs.{overlays,config,buildPlatform}`.

This is the status quo. It is possible to fix this by pinning `<nixpkgs>` to a wrapper that pulls those in, I suppose, but it feels like it further increases complexity to not a huge benefit.

>     * it is not equal to the global `nixpkgs` registry entry, so it doesn't behave like `nixpkgs` on non-NixOS

I think this one is more offensive mutable state by default than even channels, because it changes from underneath you without any user intervention. So in a certain sense it increases the predictability of what using the reference will do.

Pinning also speeds up evaluation and avoids downloading things as much, reusing build products.

The flake registry, as it is, is spooky action at a distance.

> It reinforces `NIX_PATH`, which I believe we should try to move away from.

I think the broken part of `NIX_PATH` is that it's mutable and not versioned with the configuration. I think it's an overall reduction in brokenness to at least pin it.

Both of the mechanisms here are already spooky action at a distance, and this at worst tames them by default.

Currently in a flake config without doing either of these things (or ... using channels ?), there's no way of making an ephemeral shell that doesn't change overnight without manually grabbing the commit id of nixpkgs.

I'm on board with possibly excluding the flake registry pin by default but `NIX_PATH` pinning seems obviously good. But on the other hand this almost encourages additional use of `NIX_PATH` by making using the flake ironically slower and not predictable and not pinned.
