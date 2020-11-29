From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium via ozone/wayland can not play videos
Date: Sun, 29 Nov 2020 17:24:43 +0000
Message-ID: <104885.c735427502@nixpkgs.nixlore.dev>
In-Reply-To: <104885@nixpkgs.nixlore.dev>
References: <104885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104885#issuecomment-735427502
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to fix this in 2d5bb88418f7082136de44a5b1665efc8dd3ad80 but didn't realize that this was a no-op as `ozone_platform_gbm` is now called `ozone_platform_drm` (better name) and defaults to `false`.
**Edit:** And apparently I misread `use_wayland_gbm` (defaults to true) as `ozone_platform_gbm`... :o
I also tried M88 but still couldn't play any videos without the extra flag.

@MetaDark I've compared your `GpuMemoryBuffers Status` output to the one on my test system but surprisingly I get exactly the same output. Are the `gfx::BufferFormats` also all unsupported on your system (not sure how they're different but I recently saw them being used in the VA-API code - not sure about the normal video decoding tough)?:
```
gfx::BufferFormats supported for allocation and texturing	R_8: not supported, R_16: not supported, RG_88: not supported, BGR_565: not supported, RGBA_4444: not supported, RGBX_8888: not supported, RGBA_8888: not supported, BGRX_8888: not supported, BGRA_1010102: not supported, RGBA_1010102: not supported, BGRA_8888: not supported, RGBA_F16: not supported, YVU_420: not supported, YUV_420_BIPLANAR: not supported, P010: not supported
```
