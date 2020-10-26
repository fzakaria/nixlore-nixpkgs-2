From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 26 Oct 2020 13:11:21 +0000
Message-ID: <100655.c716536022@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-716536022
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For your reference, the way the runtime is meant to work is:

* Start from a Steam Runtime 2 'soldier' container. This is basically Debian 10 with a small number of patches, backports and additional packages.
* Look for graphics drivers (Mesa and/or NVIDIA-proprietary) in what we call the *provider*, which is normally meant to be the host system (but because you are running Steam in a bwrap container to get a FHS layout, what we thought was the host system is really your FHS container). Use them in the container. This works by mounting the provider on `/run/host` (or sometimes `/run/gfx`), and creating symbolic links in `/overrides` (or sometimes `/usr/lib/pressure-vessel/overrides`, see the source code) that point into that directory, and setting environment variables that make graphics driver loaders like GLVND and vulkan-loader look there in preference to `/usr`.
* Recursively look up the libraries that the graphics drivers depend on, such as glibc and libdrm.
* For each dependency library, look at the version in the provider and the version in the runtime, and try to figure out which one is newer. If the runtime version is newer, keep it. If the provider version is newer, drop it into `/overrides` in the same way we do for graphics drivers. We have to do this because libraries in the runtime are entitled to depend on `libfoo >= the runtime version`, and graphics drivers from the provider are entitled to depend on `libfoo >= the provider version`, so the only way we can guarantee to satisfy both of those dependencies is to choose whichever `libfoo` is newest.

This is all quite complicated, even on close-to-FHS systems like Fedora/SUSE (FHS, with 32-bit `/usr/lib` and 64-bit `/usr/lib64`), Debian/Ubuntu (FHS but with special multiarch library directories like `/usr/lib/x86_64-linux-gnu`), and Arch Linux (FHS but reversing the libQUAL directories so `/usr/lib` is 64-bit and `/usr/lib32` is 32-bit). As you can imagine, when you run it on an entirely non-FHS layout (NixOS) and trick it into looking like FHS by using bwrap, everything gets even more confusing.

If the libraries we have stolen from your host system (graphics drivers and glibc) have any hard-coded paths in them, for example pointing into `/nix`, then we need to somehow make those paths exist inside the final container. This is part of why you have found that you need `--filesystem=/nix`.

We also need to make sure the glibc inside the final container can find standard Steam Runtime libraries like `libtinfo.so.6` in their Debian-style locations, otherwise none of our executables will work. On close-to-FHS systems like Fedora, Debian and Arch, the host system's glibc will automatically search `/etc/ld.so.cache`, and our container ships with a `/etc/ld.so.cache` that knows about all the libraries we provide in the Steam Runtime, so it works. However, on more unusual systems like Exherbo where the cache filename hard-coded into `ld.so` is different, this won't work, and on entirely non-FHS systems like NixOS, all bets are off.

We have some work-in-progress to add a mode where instead of relying on `LD_LIBRARY_PATH` to load `/overrides`, we run `ldconfig` during container setup to regenerate `ld.so.cache`. This is primarily for the non-Proton use-case (native Linux games), to fix games that incorrectly clear the `LD_LIBRARY_PATH`, instead of correctly prepending or appending their bundled library directories to it. However, as a side-effect this will definitely help Exherbo (because we can make the new cache available at the filenames *their* glibc expects, in addition to the filename *our* glibc expected), and might also help you.

So, a question for you: is there a location where we could put a `ld.so.cache`, such that the `ld.so` from NixOS' glibc will automatically load it, and will find all the libraries listed there?

The other way we could potentially make this work is that at the moment, pressure-vessel cannot run successfully inside a Flatpak container, unless you disable all the sandboxing/security (which is a early prototype code rather than something we genuinely expect gamers to do). However, [we want it to be able to run from the Flatpak version of Steam](https://github.com/flatpak/flatpak/issues/3797), either optionally or always using the freedesktop.org runtime (which is basically the same close-to-FHS layout as Debian) as the provider of graphics drivers. If NixOS has a working version of Flatpak, then this would provide a way to run Steam and pressure-vessel, bypassing all the issues that come with trying to reconcile NixOS' non-FHS layout with the close-to-FHS layout of the Steam Runtime.
