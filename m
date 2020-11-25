From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium via ozone/wayland can not play videos
Date: Wed, 25 Nov 2020 17:43:01 +0000
Message-ID: <104885.c733853969@nixpkgs.nixlore.dev>
In-Reply-To: <104885@nixpkgs.nixlore.dev>
References: <104885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104885#issuecomment-733853969
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh, I wonder if the issue is related to the graphics card / drivers you're using.

Yeah, I was wondering about that too. The drivers are a very likely candidate for such issues (there are a lot of driver specific hacks/workarounds in Chromium, their supported features differ, and GPU drivers have bugs/regressions too).

From [ozone/wayland: do not return supported buffer formats if gbm disabled.](https://chromium.googlesource.com/chromium/src/+/3fd9f2846e7ac74bde9c13e9641ab0ae55ae7636) it seems less driver related (if ozone_platform_gbm/use_wayland_gbm = false still disables the dmabuf path) but if the driver doesn't support any of Chromium's GpuMemoryBuffers (at least the ones used for playing the video) it should coincidentally work.

Anyway, thanks for your additional information! :)
Could you please also provide the "GpuMemoryBuffers Status" output from `chrome://gpu/` (screenshot or text)?

I forgot to safe it on my test system (some where supported) but on my laptop they're currently all software only (but I think that isn't due to the driver):
```
GpuMemoryBuffers Status
R_8	Software only
R_16	Software only
RG_88	Software only
BGR_565	Software only
RGBA_4444	Software only
RGBX_8888	Software only
RGBA_8888	Software only
BGRX_8888	Software only
BGRA_1010102	Software only
RGBA_1010102	Software only
BGRA_8888	Software only
RGBA_F16	Software only
YVU_420	Software only
YUV_420_BIPLANAR	Software only
P010	Software only
```
