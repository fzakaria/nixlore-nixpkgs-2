From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 02 Feb 2021 20:04:44 +0000
Message-ID: <100655.c771941181@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-771941181
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> alright, now it says this:
> 
> ```
> libGL error: pci id for fd 130: 1002:731f, driver (null)
> libGL error: No driver found
> libGL error: failed to load driver: (null)
> libGL error: unable to load driver: swrast_dri.so
> libGL error: failed to load driver: swrast
> ```
> 
> maybe mesa isn't in the `ld.so.cache`?
> 
> edit: `libGLX_mesa.so` is in fact in the cache.

That's a failure in wine, it needs mesa's software renderers even in the presence of hardware. The fact that it got to wine is already progress. For this, could you do `cat /run/current-system/sw/bin/steam`, look at the top for a closure that ends in `steam-fhs`, and check if `/lib{64,32}/dri/(swrast and a few others)_dri.so` exist in there? If not, mesa is somehow not in the steam expression when built in your config. If they exist, maybe they also need to be explicitly added to cache, I don't think I did it explicitly.

Considering @Oro's comment, this is probably an issue with AMD. There's probably some extra setup I didn't account for, I'm also on nvidia.
