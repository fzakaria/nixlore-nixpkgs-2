From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS application are unable to find OpenGL drivers
Date: Tue, 21 Jul 2020 18:46:42 +0000
Message-ID: <93489.c662041070@nixpkgs.nixlore.dev>
In-Reply-To: <93489@nixpkgs.nixlore.dev>
References: <93489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93489#issuecomment-662041070
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that vmware does not even exist in the drivers I specified, yet the applications still find it somewhere.

I'll try to clear the confusion. There are in a fact 3 parts of a driver: 

1. The kernel driver, which does the actual talking to the hardware. This is provided as a kernel module and is enabled by
adding it to the `boot.initrd.availableKernelModules` option.

2. The device-dependent X (DDX), which is the component of the X server that draws the screen. This is provided by several packages which you install by setting `services.xserver.videoDrivers`.

3. The Gallium driver in Mesa. Mesa is collection of graphics API (like OpenGL, Direct3D, etc.), which are themselves implemented in a lower-level API called Gallium. The Gallium drivers implement this API either using the kernel driver of the GPU (like nouveau) or software rendering (like llvmpipe). You don't need to enable/install these drivers: they are all available within mesa.

I think VMware is just the original author of the llvmpipe driver: it has nothing to do with virtualisation.

> ...the applications just fall back to llvmpipe (meaning, no GPU used at all):

Can you check you don't have the `LIBGL_ALWAYS_SOFTWARE` variable set to true? Maybe you did some testing and forgot to remove it. 

You should also try forcing nouveau by setting `GALLIUM_DRIVER=nouveau` and check with glxinfo.
