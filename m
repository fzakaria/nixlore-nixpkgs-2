From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sun, 31 Jan 2021 20:28:02 +0000
Message-ID: <100655.c770445167@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-770445167
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just came back, turned on my computer, and now both 32bit and 64bit games work properly. Guess it was just a temporary issue. I will describe what I did (in simplified order, not the order I did it in nor with the changes that didn't help), and later provide a branch in my repository for further testing.

1. Removed our glibc patch that makes it use `PREFIX` instead of `SYSCONFDIR` for `ld.so.cache`. Also changed the configure options so that `sysconfdir=/run/current-system/sw/etc`, which makes ld.so look for the cache in this path;
2. Changed the `nixos/modules/config/system-path.nix` expression to create the aforementioned cache with the selected OpenGL graphics drivers plus any libraries in the system path. This last part may not be necessary, but I think it is, so that pressure-vessel can find our versions of the driver's dependencies;
3. Passed the drivers to the Steam FHS expression, so that we can put the Vulkan and EGL ICDs in their proper place inside the bwrap;
4. Modified the Steam FHS expression to remove the nix prefix from the Vulkan ICDs (EGL works out of the box), and add a 32 bit nvidia ICD if the 64 bit one is present;
5. Added `VK_ICD_FILENAMES` to the bwrap profile, with all the possible non-nix paths to the ICDs. Since this is added to the profile, I believe overriding before calling Steam will work too, this can be done to make sure one driver will be used;
6. Added `mesa.drivers` as a dependency to the Steam expression, we need the DRI drivers to be in the container, next to `lbGLX_mesa.so.0`, as smcv mentioned;
7. Did a system rebuild, which took ages due to the ripples of modifying glibc;
8. Added the cache paths to steam-runtime-tools and libcapsule, copying the build results like in my previous attempt.
