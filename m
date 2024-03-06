From: "Andreas02-dev" <Andreas02-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Wed, 06 Mar 2024 14:40:35 +0000
Message-ID: <225743.c1981020050@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1981020050
X-GitHub-Login: Andreas02-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## Reporting Success
> 
>     * Device: Lenovo X1 Carbon Gen 11 21HMCTO1WW
> 
>     * `Linux 6.7.5 #1-NixOS SMP PREEMPT_DYNAMIC Fri Feb 16 18:14:32 UTC 2024 x86_64 GNU/Linux`
> 
>     * `24.05pre586498.0e74ca98a74b (Uakari)`
>       
>       * With [Tracking Issue: Intel MIPI/IPU6 webcam-support #225743 (comment)](https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1916499267)

Does this still work on 6.7.6 for you? I'm getting the following error when trying to build this for my XPS 13 Plus:
```
unpacking source archive /nix/store/95fzc7ihq77ppi9hpsxwyqwysw0hm51l-libcamera
source root is libcamera
Running phase: patchPhase
applying patch /nix/store/2v8fxcpim2njaxpxjwbwxgc5ms2yv36w-libcamera-sphinx7.0-compat.patch
patching file Documentation/theme/layout.html
applying patch /nix/store/laa26azykh3w2kf47d2zik89sjyg5y4a-0001-libcamera-pipeline-simple-fix-size-adjustment-in-val.patch
patching file src/libcamera/pipeline/simple/simple.cpp
Hunk #1 succeeded at 995 (offset -2 lines).
applying patch /nix/store/sim113ba9gz78a3j66p0sbjmjm4xgby6-0002-libcamera-internal-Move-dma_heaps.-h-cpp-to-common-d.patch
Cannot rename file without two valid file names
2 out of 2 hunks ignored
patching file include/libcamera/internal/meson.build
Hunk #1 succeeded at 24 (offset -1 lines).
Cannot rename file without two valid file names
8 out of 8 hunks ignored
patching file src/libcamera/meson.build
can't find file to patch at input line 157
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/src/libcamera/pipeline/rpi/vc4/meson.build b/src/libcamera/pipeline/rpi/vc4/meson.build
|index cdb049c5..386e2296 100644
|--- a/src/libcamera/pipeline/rpi/vc4/meson.build
|+++ b/src/libcamera/pipeline/rpi/vc4/meson.build
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
1 out of 1 hunk ignored
can't find file to patch at input line 169
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/src/libcamera/pipeline/rpi/vc4/vc4.cpp b/src/libcamera/pipeline/rpi/vc4/vc4.cpp
|index 26102ea7..3a42e75e 100644
|--- a/src/libcamera/pipeline/rpi/vc4/vc4.cpp
|+++ b/src/libcamera/pipeline/rpi/vc4/vc4.cpp
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
2 out of 2 hunks ignored
error: builder for '/nix/store/f9bm0922lzqvhwzdrilflrd0g5q6lsd8-libcamera-0.0.5.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/jfavaskk7qbghlkh9pf3r8dq8m4ky6rn-pipewire-1.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hsii54znqhkigc16ma40kqsnm7bkriyw-etc.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-linux-config-6.7.6.drv-3/linux-6.7.6/arch': Directory not empty
error: 1 dependencies of derivation '/nix/store/6cpxb2v3dwnx12ngk6j2b81n8wsgcfrm-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1hsd1wfia1p1l2nr0qilsjmb4k8j8nxq-nixos-system-xps-23.11.4801.b7ee09cf5614.drv' failed to build
```
