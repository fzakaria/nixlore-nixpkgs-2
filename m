From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sun, 17 Jan 2021 22:56:36 +0000
Message-ID: <100655.c761895541@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-761895541
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think #102178 has the right idea, and may remove the need for the extra LD_CACHE variable. However, I would suggest that instead of creating a cache in bwrap, we create a cache in the environment for pressure-vessel, and tell pressure-vessel/capsule-capture-libs to also look at `$PRESSURE_VESSEL_GRAPHICS_PROVIDER/etc/ld.so.cache`.

I did this, and it worked very well. It crosses off adding the LD_CACHE variable, also no need for adding more custom paths, since the default `(provider)/etc/ld.so.cache` is where I put the cache, and it removes the need for searching LD_LIBRARY_PATH in `soname-match:`, since we can place all the libraries per-system very consistently in nix. Also removes a few edits from pressure-vessel.

This makes my contribution to libcapsule a single-line edit: precisely [here](https://gitlab.collabora.com/vivek/libcapsule/-/blob/e59349beb8b554900cec843a607cff9dc59ddda7/utils/capture-libs.c#L1016 "Line to change"), I think it should be `soname-match:libGLESv2_*.so.*` instead of `soname:libGLESv2_*.so.*`. The way it is, it will search for a library with literal asterisks, and fail.

@smvc, I think it would be easier for you to edit the line and commit, but if you want I can open an issue for that.

As an update, I noticed the Vulkan implicit and explicit layers aren't being passed to inside the container (the ICDs are, though). Sekiro didn't seem to care, it ran anyway, but I'll get those working, it might matter later.
