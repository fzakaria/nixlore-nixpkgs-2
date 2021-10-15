From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deprecate usage of OpenGL utilties and NixOS options.
Date: Fri, 15 Oct 2021 20:22:45 +0000
Message-ID: <141803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141803
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~The `/run/opengl-driver/` directory contains more than just opengl libraries now. It also includes vulkan implementations, machine learning libraries, hardware-accelerated encoding and decoding, opencl implementations, and many others.~~ Directory renaming is now out of scope

This directory is also being used as the way to get access to the host machines gpu drivers. I think it's another source of confusion for many users to have to add `addOpenGLRunpath` so that they can get a vulkan game / cuda workload / opencl workload to work.

I think we should deprecate this prior to the 21.11 release, and fully move it to  something like `/run/gpu-driver/` or something more representative of the desired affect.

~~I would also like if someone specifies a value for `services.xserver.videoDrivers`, that they would also get the gpu libraries mounted automatically instead of needing to do a separate `hardware.opengl-drivers.enable = true;`.~~ This was done in https://github.com/NixOS/nixpkgs/commit/02cef04c8187 

cc @ryantm 

EDIT: roadmap (2.5 years later... lol):

- addOpenGLRunpath -> addDriverRunpath
  - Init addDriverRunpath: #269475
  - Deprecate ~~addOpenGLRunpath~~ `cudaPackages.addDriverRunpath`: https://github.com/NixOS/nixpkgs/pull/281576

- autoAddOpenGLRunpathHook -> autoAddDriverRunpath
  - Init autoAddDriverRunpath: #297212
  - Deprecate cudaPackages.autoAdd{OpenGLRunpathHook,DriverRunpath}:
    -  #300277
    -  #300278
    -  #300287
    -  #300288
    -  #300290
    -  #300292
    -  #300293
    -  #300294
    -  #300295
    -  #300296
    -  #300297
    -  #300298
    -  #300299
    -  #300300
    -  #300301
    -  #300302
    - #300321
- NixOS Module changes: TODO @atemu?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141803
