From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/cagebreak: Fix the test
Date: Mon, 17 May 2021 16:48:16 +0000
Message-ID: <123381.c842476831@nixpkgs.nixlore.dev>
In-Reply-To: <123381@nixpkgs.nixlore.dev>
References: <123381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123381#issuecomment-842476831
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, sorry about the WIP PR, I realized too late that I forgot to consider the `cagebreak` console output which won't land in the test output. There was the following error:
```
MESA-LOADER: failed to open virtio_gpu: /run/opengl-driver/lib/dri/virtio_gpu_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri)
failed to load driver: virtio_gpu
MESA-LOADER: failed to open kms_swrast: /run/opengl-driver/lib/dri/kms_swrast_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri)
failed to load driver: kms_swrast
MESA-LOADER: failed to open swrast: /run/opengl-driver/lib/dri/swrast_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri)
failed to load swrast driver
00:00:00.010 [ERROR] [backend/drm/renderer.c:28] Failed to create GBM device
00:00:00.010 [ERROR] [backend/drm/backend.c:201] Failed to initialize renderer
00:00:00.012 [ERROR] [backend/backend.c:174] Failed to create DRM backend
00:00:00.012 [ERROR] [backend/backend.c:312] Failed to open any DRM device
00:00:00.016 [ERROR] [../cagebreak.c:313] Unable to create the wlroots backend
```

Which finally made me realize that `hardware.opengl.enable = true;` is missing (didn't consider that as for Cage and Sway this is done by the module and for this test it was previously covered by using the X11 module).

XWayland still fails and tbh I wasn't motivated enough to look into that so I've disabled it for now (the XWayland part worked when I reproduced the test manually and it works for the Sway module so it should certainly be possible to get it to work but it couldn't figure it out from the console output alone).

@ofborg test cagebreak
