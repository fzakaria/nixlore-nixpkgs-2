From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 11 Jan 2021 09:47:19 +0000
Message-ID: <100655.c757820803@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-757820803
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the NixOS maintainers might prefer a compromise like #59595 + SteamRT supporting a Nix-specific cache path

On the SteamRT side, we need to support OS-specific ld.so cache paths for at least Exherbo and Clear Linux *anyway* (neither uses the conventional `/etc/ld.so.cache`), so we already need to have the machinery for that, and adding a Nix-specific cache path next to those would just mean one more entry in an array of known ld.so caches.

This isn't fully implemented yet, but I'm hoping to get to it within the next few weeks.

> Can get the runtime launch an xterm, but the graphics drivers aren't passed through yet

If your graphics drivers are installed in unusual places, you might be able to get somewhere by setting variables like `LIBGL_DRIVERS_PATH`. There's a semi-complete list in [the man page](https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/master/pressure-vessel/wrap.1.md) but the actual code is [SrtGraphics](https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/master/steam-runtime-tools/graphics.c) (which is intended to search all the same paths that would be searched by the real graphics driver loader on any host system, erring on the side of searching more paths rather than fewer paths).
