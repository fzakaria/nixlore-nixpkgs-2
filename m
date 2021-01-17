From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sun, 17 Jan 2021 18:09:13 +0000
Message-ID: <100655.c761854542@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-761854542
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent yesterday organizing the commits in proper order, cleaning up some debug tricks, and most importantly, I got rendering on the nvidia card to work as well. I'll start with that, and then answer all the suggestions.

### Hardware rendering

As it turned out, hardware rendering was not working because, even tough pressure-vessel asked capsule-capture-libs to get all the libnvidia_\*.so.\* libraries with `soname-match:libnvidia_(each of them).so.*`, the helper, when in this code path specifically, would first check if there was an entry for it in the cache, and only if so check LD_LIBRARY_PATH, provider and default paths for it. Because the stock cache I was using from the soldier runtime didn't have these, it skipped them. I made it look in LD_LIBRARY_PATH after failing to look in the cache, and that got it working, but reading your suggestions I think there's a better approach, I will comment on it further down.

### Comments on suggestions

> Why didn't you provide `/lib64/ld-linux-x86-64.so.2` by running steam in a tiny `bwrap --tmpfs /lib64 --bind ${glibc.out}/lib64/ld-linux-x86-64.so.2 /lib64/ld-linux-x86-64.so.2`?

Unless I'm very mistaken, wrapping the Steam Client does not affect pressure-vessel in this regard. I didn't make any modifications to the Steam expression, and it's still bwraped, but that didn't seem to help. pressure-vessel apparently still needs to find the dynamic linker of its own accord, and for that I could only think of:

* bwrap pressure-vessel: didn't think it was possible, wouldn't it require Steam to call it bwraped?
* use an explicit linker call: went with this;
* patchelf: would be undone by the client.

If there's a another alternative, however, it would be awesome, because then all the explicit interpreter logic I added gets voided.

> (However #102178 also looks promising.)

and

> If you are setting up an environment specifically for pressure-vessel _anyway_, then I think I'd prefer to either use one of the cache paths that capsule-capture-libs already needs to know about, or add a new cache path for NixOS

I think #102178 has the right idea, and may remove the need for the extra LD_CACHE variable. However, I would suggest that instead of creating a cache in bwrap, we create a cache in the environment for pressure-vessel, and tell pressure-vessel/capsule-capture-libs to also look at `$PRESSURE_VESSEL_GRAPHICS_PROVIDER/etc/ld.so.cache`. Since on the nix side we can make sure it has all the correct paths with no need for variable expansion, I think this would be a great improvement. This would also remove the need for the patch that got hardware rendering working though searching LD_LIBRARY_PATH, we can make sure ld.so.cache has all the paths we need.



> > This had the nasty side-effect of breaking the logic to find the executable's own directory, so I had to redo that to use /proc/self/cmdline instead of /proc/self/exe
> 
> I'd prefer to avoid this if we can, because `argv[0]` in `/proc/self/cmdline` is arbitrary

To be a bit more specific, /proc/self/cmdline's `argv[0]` is not what my logic looked at. In the explicit linker case, that also wouldn't be our executable, since the first thing on a call with the linker explicit is usually the linker. Instead, I looped though the command line looking for something that ended in the expected executable name, pressure-vessel-wrap, for example. However, if we could find a way to properly pass the linker implicitly, as I commented in my first suggestion reply, this logic would be unneeded.

> Perhaps a `PRESSURE_VESSEL_PREFIX` environment variable taking precedence over `/proc/self/exe` would be better?

This is also a good approach. I didn't want to clutter the environment with yet another variable for this, but it might not be so bad.

> if a Vulkan layer or ICD references a library by a path like `/usr/$LIB/foo/libfoo.so`, we can't evaluate that path in an arbitrary sysroot, because we can't know how the sysroot's glibc would expand `$LIB` [...]  You can work around this by making sure the graphics drivers' JSON metadata files always list either a bare SONAME, or an absolute path without those special tokens

I wasn't aware of this limitation, but I modified the JSON files on the nix side anyway to point inside the sysroot, and it's working.

> > Why didn't you provide /lib64/ld-linux-x86-64.so.2
>
> I would have expected that you'd need this to run Steam correctly, anyway?

As I said, I didn't do anything in the Steam expression, so I don't know exactly how it works, nor if that's actually needed for it run. Since pressure-vessel builds its own environment, Steam's environment doesn't seem to interfere. From this, it may actually be possible further down the line to remove some of the dependencies we add to Steam, since pressure-vessel can get get them from the sysroot. This part is just speculation, though.

Oh, I guess I should have mentioned I ran steam from the command line with the appropriate variables set, but in the final expression we would just add them to the wrapper.

### What's next

For now, I'll try and apply these suggestions and ideas, then report back with my findings. When we feel comfortable with the solution I can provide a Gitlab repo for pulling from.
