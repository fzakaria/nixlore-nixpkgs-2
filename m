From: "brandonweeks" <brandonweeks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: add /run/opengl-driver/share/vulkan/icd.d/ to path
Date: Sat, 22 Jan 2022 05:50:33 +0000
Message-ID: <155452.c1019069069@nixpkgs.nixlore.dev>
In-Reply-To: <155452@nixpkgs.nixlore.dev>
References: <155452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155452#issuecomment-1019069069
X-GitHub-Login: brandonweeks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I assume Google Chrome doesn't use the wrapped Vulkan loader from NixOS then?

That appears to be the case. As far as I can tell `vulkan-loader` is part of `libvulkan.so.1` that is shipped with Chrome. Also, removing the `vulkan-loader` bits has no effect.
> 
> Just do be sure: Does `vulkaninfo` from the `vulkan-tools` package run fine on your system (without overriding any environment variables)?

Yup, `vulkaninfo` looks good on my machine.
> 
> Adding this workaround for Google Chrome is not ideal (e.g. that path might change at some point: #141803) but I guess we can merge it if necessary. The commit message needs to be improved (adding the relevant information from your PR description to the body) before merging but I can also handle that via GH's squash and merge (out of laziness).

Instead of hard coding the path, I now use the path defined by `addOpenGLRunpath`, which is the same path the system `vulkan-loader` package uses.

>
> Looking at the driver discovery documentation for Linux it seems like `$XDG_DATA_DIRS` is indeed the most appropriate option: https://github.com/KhronosGroup/Vulkan-Loader/blob/60d17fe6c65befa0a738b6c33da2eb0670055f3b/docs/LoaderDriverInterface.md#driver-discovery-on-linux
> 
> The NixOS documentation (just for reference): https://nixos.org/manual/nixos/unstable/index.html#sec-gpu-accel-vulkan
> 
> Anyway, thanks for looking into it!
