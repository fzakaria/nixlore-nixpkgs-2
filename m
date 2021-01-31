From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sun, 31 Jan 2021 23:36:48 +0000
Message-ID: <100655.c770472346@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-770472346
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> plus any libraries in the system path. This last part may not be necessary, but I think it is, so that pressure-vessel can find our versions of the driver's dependencies

I think you are correct. Whatever graphics drivers you intend to use, pressure-vessel needs capsule-capture-libs to be able to find their dependencies in the system library search path - which for capsule-capture-libs' purposes, either means `LD_LIBRARY_PATH` or `ld.so.cache` (it does not currently implement `RPATH` or `RUNPATH`).

For the graphics drivers themselves, some categories of driver are expected to be in the system library search path and some are not. Loader libraries (Vulkan-Loader, GLVND, etc.) are expected to be in the system library search path, and so are GLVND GLX drivers (`libGLX_*.so.0`). Most other loadable modules are not: EGL ICDs, Vulkan ICDs, and Vulkan layers are in locations described by JSON manifests; Mesa and VA-API DRI modules are in a `dri/` directory, which we assume can be located either by an environment variable or relative to the library that will load them; and I can't immediately remember how VDPAU works. If in doubt, check the implementation of `SrtGraphics` in `steam-runtime-tools/graphics.c`, which attempts to replicate all the loader libraries' logic for finding libraries.

If in doubt, you can run the Steam Runtime's `steam-runtime-system-info` diagnostic tool, in the same environment from which you would run Steam or pressure-vessel-wrap (so for NixOS that's your Steam-compatible FHS environment, or on broadly FHS-compatible systems like Debian and Arch it's the real host system). It uses the same `SrtGraphics` code as pressure-vessel, so if it finds a graphics driver, so will pressure-vessel, and if it does not, pressure-vessel will not find it either.

Sometimes drivers are listed as "extra" in the diagnostic tool. This means that `SrtGraphics` has found them and included them in its diagnostic report for completeness, but does not think the OS would actually load them. pressure-vessel will *not* import these "extra" drivers into its container, to avoid pulling in a driver that is actually broken (for example leftovers from an old installation).

> add a 32 bit nvidia ICD if the 64 bit one is present

This should only be necessary if they have different content (a different `library_path`). If they would have identical content in two different filenames, then you shouldn't need to do this - one JSON file should be sufficient (like in Debian's packaging of the NVIDIA driver).

> I think ldconfig is breaking [our ability to find DRI drivers] by resolving symlinks

If you have total control over the FHS-compatible environment *anyway*, then you should be able to force `SrtGraphics` to look in the same places Mesa and libva do, by setting the environment variable(s?) to tell them which directories the DRI drivers are in. That might be the easiest way to force the issue. Presumably you'll need a 2-element search path, for x86_64 and i386.

We try to implement the same search behaviour as the real loader libraries, including the environment variables that force them to look in specific places. Inside pressure-vessel's container, we reset those environment variables to paths below `/overrides`, to force the various loaders to look where *we* want them to look.
