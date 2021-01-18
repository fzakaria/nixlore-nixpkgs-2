From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 18 Jan 2021 23:13:10 +0000
Message-ID: <100655.c762508675@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-762508675
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a final test, I'm rebuilding my entire system with nixpkgs overriden to be the modified version I made the container from. That will test that the actual full system doesn't break for some reason. It will take a while, though, so I'll leave it running and sum up the modifications that I found to be necessary. This was done by reverting each commit and seeing if it broke, leaving the ones in which it did. There's also a few I didn't comment on yet, but overall its not too major. It turned out simple modifications sufficed.

## Summary

- Total number of commits: 5;
- Commits to [steam-runtime-tools](https://gitlab.steamos.cloud/steamrt/steam-runtime-tools): 4;
- Commits to [SteamLinuxRuntime](https://gitlab.steamos.cloud/steamrt/steamlinuxruntime): 1;
- On steam-runtime-tools:
  - 2 files changed: `pressure-vessel/runtime.c` and `steam-runtime-tools/graphics.c`;
  - 102 insertions;
  - 35 deletions;
- On SteamLinuxRuntime:
  - 1 file changed: `depot/_v2-entry-point`;
  - 35 insertions;
  - 0 deletions;

## Run down of changes

### steam-runtime-tools

1. Changed some library searches that didn't take the graphics provider into account;

2. Append two new paths to `LD_LIBRARY_PATH` before searching for libraries;

3. When copying the provider's ld.so, look in a path with the arch tuple, like `/lib/i386-linux-gnu/ld-linux.so.2`;

    This is one I'm not super comfortable with. I don't know if its common for distros to have the path above, I just used this differentiation between 64 and 32 bit because it's used elsewhere in pressure-vessel. Without some distinction, the 64 bit ld.so gets mounted to the 32 bit's location. I imagine this could be a problem for other distros as well, if they swap lib and lib64 with lib32 and lib. This particular "fix" was just a way to get it working, but I think there's a deeper issue here. Maybe make capsule-capture-libs return `/lib32/ld-linux.so.2` for the 32 bit interpreter?

4. When enumerating Vulkan layers, if the provider is not `/`, add a hard-coded plain `/usr/share/(suffix)` to the search path.

    Without this, it will test for the XDG paths inside the sysroot, and fail, because there is no `(sysroot in nix store)/(XDG path in nix store)/usr/share/(suffix)`. The reason is the same for as to why `VK_ICD_FILENAMES` shouldn't contain the provider.

### SteamLinuxRuntime

1. > The changes relates to driver variables, like LIBGL_DRIVERS_PATH and VK_ICD_FILENAMES.
    
    Add the `PRESSURE_VESSEL_*` counterparts to these.

    Additionally, fix this problem:

    > /home/user/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/pressure-vessel/bin/pressure-vessel-adverb: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory

    by unsetting `LD_PRELOAD` in `_v2-entry-point` and setting it back in `pressure-vessel-unruntime` (no changes needed in steam-runtime-tools for this). Turned out the C++ code had nothing to do with pressure-vessel, it's `gameoverlayrenderer.so` that uses C++.

## What's next

For now, I have to wait for my system to build and then I can test it in the fully fledged non-hacky environment.

In the meantime, we can discuss these changes, see if there's any issues with them, and try and find a better solution to the interpreter problem I wasn't sure about. When that's done, I think opening a remote repository for a final, formal revision is in order, do the same for the nix complement, and then, hopefully, play some games.
