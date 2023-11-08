From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Wed, 08 Nov 2023 19:01:21 +0000
Message-ID: <225513.c1802480247@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1802480247
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I'm new to Julia but `juliaPackages`/`julia.withPackages` sound very desirable (scale issues aside).

Still reading the thread, but a few comments right away:

> And if you look at a Libglvnd_jll release, it contains essentially the same .so files as Nixpkgs libglvnd

Just to get onto the same page, is my understanding correct that Julia's Pkg ships pre-built binaries, and the new package set would consist of those prebuilt packages? I imagine we "always" want to use nixpkgs' `libglvnd` (and other "system" libraries), both for better NixOS support (`/run/opengl-driver/lib` awaremess) and in general because that means that patches applied to nixpkgs' libglvnd apply globally

So yes, some sort of an override mechanism will eventually be needed. Poetry2nix and dream2nix had to implement some as well

> (It also contains the headers, which the Nix version doesn't. Hopefully that doesn't present a problem.)

They're in `libglvnd.dev`

> I spent a little time trying to see if there was an established conventional way of toggling opengl support for a package on in nixpkgs (maybe a openglSupport = true; argument?), but I didn't see a clear consistent approach

The ugly-but-consistent approach is to always add `/run/opengl-driver/lib` to RUNPATHs (using `addOpenGLRunpath`/`autoAddOpenGLRunpathHook` hooks that you've found) for packages that potentially may try to access userspace drivers (OpenGL, Vulkan, CUDA, ...) at runtime

> Another consideration is that not every Nix user is on NixOS, so it might not be appropriate to add links to /run/opengl-driver/ etc. in all cases

It's perfectly fine to add `/run/opengl-driver/lib` unconditionally, because on non-NixOS/FHS distributions this path just wouldn't exist and the dynamic linker would go on and try other search paths

> CUDA: there is probably a similar issue to the OpenGL one above when it comes to leveraging hardware-specific CUDA libraries.

OK, I just had a brief look at `CUDA.jl`. It can work but it may be weird.

1. `Pkg` tries to vendor all of the dependencies and ship a ton of prebuilt native libraries.
2. `Pkg` detects "system libraries" at build time, and configures the package differently depending on what it sees around. This includes the CUDA userspace driver `libcuda.so`, and the CUDAToolkit libraries: if it doesn't find the driver, it downloads _some_ other version of `libcuda.so` and then at runtime it refuses to accept the one deployed by NixOS (`you are using an unsupported platform: this version of CUDA.jl only supports Linux (x86_64, aarch64, ppc64le) and Windows (x86_64), while your platform was identified as x86_64-linux-gnu-libgfortran5-cxx11-libstdcxx30cuda+none-julia_version+1.9.3-cuda_local+false;`). This is very odd, because the file they download is an actual driver and not a stub, then 1) it's almost guaranteed to be broken on almost every machine, seeing how `libcuda.so` comes with the kernel module and errors out on any divergence between the two, 2) (the EULA...)
3. So if you start with a clean environment and run `LD_LIBRARY_PATH=/run/opengl-driver/lib julia`, `Pkg.add("CUDA")`, then `Pkg` will respect your system's `libcuda.so`, and then later at runtime you'll be getting `CUDA.functional() = true`.
4. So what we can do, is we can show Julia/Pkg the stub `libcuda.so` at build time, and then patchelf the impure `/run/opengl-driver/lib` in, in the postFixup

Is there anything I can do to help with CUDA/OpenGL support?

Side note:

> IFD

I just wonder... If you're already using IFD, isn't it an option to compute package-names by fetching the pinned repository? Then you don't have to commit 10k lines of package names. OTOH, if committing a lot of code-generated stuff is fine, then you might as well commit the resolved dependency graph as a JSON/a bunch of JSONs, eliminating the need for IFD

---

EDIT: Seems like there's a way to disable heuristics for `CUDA.jl`: https://cuda.juliagpu.org/stable/installation/overview/#Precompiling-CUDA.jl-without-CUDA
