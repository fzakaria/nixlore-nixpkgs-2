From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Having Blender stable and LTS versions
Date: Mon, 25 Sep 2023 00:45:39 +0000
Message-ID: <256845.c1732731314@nixpkgs.nixlore.dev>
In-Reply-To: <256845@nixpkgs.nixlore.dev>
References: <256845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256845#issuecomment-1732731314
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @kirillrdy The latest version for Blender 3.3 is `3.3.11` - I think it would still be nice to have an option in nixpkgs
> 
> you can contribute this flake and add 3.3.11 https://github.com/edolstra/nix-warez/blob/master/blender/flake.nix

I'm not sure what the objective comparison is between the nixpkgs' version and the flake. 

Here's the problem I've been having with using alternative sources of Blender on `nixos-23.05` Gnome - 

## Running the flake

I have trouble using the provided flake. I can run `blender --background [...]`, which doesn't launch any windows for headless rendering. 

My Laptop has a Ryzen 7 4800H (with integrated graphics), and a GTX 1660Ti.

But if I try to start it with a window (`./result/bin/blender`) I get this - 

```
libEGL warning: MESA-LOADER: failed to open radeonsi: /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/libc.so.6: version `GLIBC_2.36' not found (required by /nix/store/avl37x32aq90xy5lq1c1b0nnqj8nc5lp-llvm-15.0.7-lib/lib/libLLVM-15.so) (search paths /run/opengl-driver/lib/dri, suffix _dri)

libEGL warning: MESA-LOADER: failed to open swrast: /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/libc.so.6: version `GLIBC_2.36' not found (required by /nix/store/avl37x32aq90xy5lq1c1b0nnqj8nc5lp-llvm-15.0.7-lib/lib/libLLVM-15.so) (search paths /run/opengl-driver/lib/dri, suffix _dri)

EGL Error (0x3001): EGL_NOT_INITIALIZED: EGL is not initialized, or could not be initialized, for the specified EGL display connection.

Managed to successfully fallback to surfaceless EGL rendering!

[... repeats x8 ...]

Warning: No OpenGL vendor detected.
blender: ../external_epoxy/src/dispatch_common.c:872: epoxy_get_proc_address: Assertion `0 && "Couldn't find current GLX or EGL context.\n"' failed.
Aborted (core dumped)
```

## Steam Blender


(UPDATE - The nvidia problem listed below also happens with nixpkgs' Blender as well, and I suspect that this issue is [upstream](https://projects.blender.org/blender/blender/issues/112168))

As of now, I'm using `steam-run ~/.local/share/Steam/steamapps/common/Blender/blender` to use a steam installed version of Blender 3.6, using my integrated GPU.

I've used Blender from steam because it auto updates and it allows you to choose a version of blender - though I can only install one version at a time.

Though it is able to render using the nvidia GPU, it is *not ideal* because with viewport previews (using EEVEE) it would default to the iGPU, causing lag on a relatively simple scene (especially with the 512 mb of VRAM my iGPU has).

I can't launch it straight from steam because it's set to launch with the dedicated GPU, which I can replicate using `nvidia-offload steam-run` - 
 ```
 EGL Error (0x300D): EGL_BAD_SURFACE: An EGLSurface argument does not name a valid surface (window, pixel buffer or pixmap) configured for GL rendering.` This also doesn't launch a window. I have trouble determining if this is upstream or not.
[... repeats x15 ..]
```

Which then the program seems to freeze and not launch any windows. I have no idea if this problem is NixOS related or upstream. `--background` works here as well.

**However, even if it works, it's not ideal for command line use, since by default you would need a steam client to install blender.**

## Flatpak Blender

I've moved away from it for a reason that I forgot. I think it has to do with the lack of HIP rendering support, no matter how much I adjusted the sandbox settings.

(edit - oh and also you are forced on the latest version too)
