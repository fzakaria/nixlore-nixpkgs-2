From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sun, 17 Jan 2021 12:25:59 +0000
Message-ID: <100655.c761803947@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-761803947
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have already been able to run Sekiro with a modified pressure vessel

This sounds great!

> am I allowed to open pull requests to steam-runtime-tools and libcapsule for us to discuss this in more detail?

I'm happy to consider patches.

I don't think it's technically possible for you to make merge requests at the moment due to the way the infrastructure is set up, but if you make git branches available to pull (on Github or gitlab.com or any other reasonable Git hosting platform) and reference them from an issue report, I should be able to open merge requests on your behalf.

> An important feature of this utility is that it allows to specify a root to look into, instead of /. So, the first thing I did was get it to read the nix store path created previously instead of /.

That's an interesting approach, and might be a good one. `PRESSURE_VESSEL_GRAPHICS_PROVIDER` was really intended for development and debugging more than for production use, but if it's easier for you to set up a sysroot containing the graphics stack without actually running Steam in that sysroot, then there's no reason we can't use it.

One thing to watch out for is that some pressure-vessel features can't work in this mode: if a Vulkan layer or ICD references a library by a path like `/usr/$LIB/foo/libfoo.so`, we can't evaluate that path in an arbitrary sysroot, because we can't know how the sysroot's glibc would expand `$LIB` (whereas if the graphics provider is `/`, we can evaluate the real path by literally trying to load it and seeing what library we get). Other special tokens like `$PLATFORM` have the same problem. You can work around this by making sure the graphics drivers' JSON metadata files always list either a bare SONAME, or an absolute path without those special tokens (which will mean you need separate JSON files for x86_64 and i386).

Or, you could run Steam in a bubblewrap environment that is more FHS-shaped than an ordinary Nix environment.

> Why didn't you provide `/lib64/ld-linux-x86-64.so.2`

I would have expected that you'd need this to run Steam correctly, anyway? The `steamwebhelper` is a 64-bit executable with ELF interpreter `/lib64/ld-linux-x86-64.so.2`, and is required for an increasing amount of Steam's UI. It's also possible that the main Steam executable will become 64-bit in future (it's currently 32-bit for historical reasons, but Steam on Linux officially requires a 64-bit CPU and OS with 32-bit multiarch/multilib).

> This had the nasty side-effect of breaking the logic to find the executable's own directory, so I had to redo that to use /proc/self/cmdline instead of /proc/self/exe

I'd prefer to avoid this if we can, because `argv[0]` in `/proc/self/cmdline` is arbitrary - a caller can set it to anything, however nonsensical, and there's no guarantee that `argv[0]` will be absolute either - whereas `/proc/self/exe` is always an absolute path. Perhaps a `PRESSURE_VESSEL_PREFIX` environment variable taking precedence over `/proc/self/exe` would be better? I think the `SteamLinuxRuntime` scripts already have that, the pressure-vessel executables just don't pay attention to it right now.

> There was also a small patch to capsule-capture-libs, as to allow passing a custom ld.so.cache location

If you are setting up an environment specifically for pressure-vessel *anyway*, then I think I'd prefer to either use one of the cache paths that capsule-capture-libs already needs to know about, or add a new cache path for NixOS, similar to what I did for Clear Linux in <https://gitlab.collabora.com/vivek/libcapsule/-/commit/22da8416> and <https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/commit/2006f556>. Other contributors to this issue were already talking about maybe configuring NixOS' glibc to read a Nix-specific ld.so.cache path, even if that cache isn't created by default.

> currently working on hardware rendering

Obviously the developers of Steam and pressure-vessel consider working hardware rendering to be rather a high priority :-) The majority of the hoops we have to jump through are to get hardware rendering to work: if we didn't need to use the host system's graphics drivers, then we'd just use a "pure" `soldier` container and it would work equally well on any host OS.

If you have access to a system with Intel graphics, that might be easier to get working than AMD or NVIDIA, even if it can't play particularly modern games.
