From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcuda.so: driver mismatch on nixos-rebuild switch
Date: Thu, 14 Sep 2023 07:56:06 +0000
Message-ID: <255070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255070
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We're linking both OpenGL and CUDA applications to libGL and to libcuda through an impure path, `/run/opengl-driver/lib`, deployed by NixOS. This path is substituted on `nixos-rebuild switch` together with the rest of the system, in which case the userspace drivers may diverge (e.g. after `nix flake update` or after updating the channels) from the respective kernel modules. In case of libcuda, we want to keep using the driver from the `/run/booted-system`, rather than from the `/run/current-system`, or the user may observe errors like:

```console
❯ nvidia-smi
Failed to initialize NVML: Driver/library version mismatch
...
❯ python
>>> import torch
>>> torch.cuda.is_available()
CUDA initialization: Unexpected error from cudaGetDeviceCount(). Did you run some cuda functions before calling NumCudaDevices() that might have already set an error? Error 804: forward compatibility was attempted on non supported HW (Triggered internally at /build/source/c10/cuda/CUDAFunctions.cpp:109.)
  return torch._C._cuda_getDeviceCount() > 0
```

...until they reboot

## mesa vs cuda

It may not be sufficient to move `/run/opengl-driver/lib` to `/run/booted-system`. From [matrix](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$PYLFtn_3_QcdOqgMNoowxaW3DwONFTSLK9IDrMO8ewU?via=nixos.org&via=matrix.org&via=nixos.dev):

> K900 ⚡️
> Mesa needs libgbm to match the driver
> And Nvidia needs the driver to match the kernelspace
> But Mesa can't have a 1:1 compatibility with the kernelspace because they don't own it
> Someone (UTC+3)
> "the driver" meaning the userspace bit?
> K900 ⚡️
> Yes
> Actually if we ever figure out dynamic GBM we could have it use the booted drivers for everything
> But then it would just as easily be able to use the new driver
> So it's like
> Still weird

### how mesa breaks

I'm not sure if this is the kind of error K900 was warning about, I tried approximately the following sequence:

```console
$ nix flake update
$ nixos-rebuild switch
$ # now /run/current-system and /run/booted-system are different,
$ # in particular nvidia-smi is broken and complains about the driver mismatch,
$ # but OpenGL apps still work correctly, e.g.:
$ kitty
$ # Now let's restore the old /run/opengl-driver/lib/libcuda.so:
$ sudo /run/booted-system/activate
$ # ...after which CUDA apps work again:
$ nvidia-smi
$ # ...but OpenGL apps are broken:
$ kitty
[258 18:52:45.973274] [glfw error 65543]: GLX: Failed to create context: BadValue (integer parameter out of range for operation)
[258 18:52:45.973294] Failed to create GLFW temp window! This usually happens because of old/broken OpenGL drivers. kitty requires working OpenGL 3.3 drivers.
$ # Now whatever the difference between `activate` and `switch-to-configuration`, recover the OpenGL apps too:
$ sudo /run/booted-system/bin/switch-to-configuration switch
```

I'll update with a reproducible example later


## Notify maintainers

@NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255070
