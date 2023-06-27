From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 5.15.118 NPE / memory fault in amdgpu (breaks system)
Date: Tue, 27 Jun 2023 00:52:07 +0000
Message-ID: <240017.c1608540557@nixpkgs.nixlore.dev>
In-Reply-To: <240017@nixpkgs.nixlore.dev>
References: <240017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240017#issuecomment-1608540557
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To quote from https://gitlab.freedesktop.org/drm/amd/-/issues/2650:

> This seems to be a regression caused by commit 1cc40dccad76 (drm/amdgpu: Fix Null pointer dereference error in amdgpu_device_recover_vram) which was a fix for 6c032c37ac3e ("drm/amdgpu: Fix vram recover doesn't work after whole GPU reset (v2)")
> 
> As a workaround, I applied the patch in reverse (patch -R) to the 5.15.118 kernel source, built, installed, restarted, and then was able to successfully launch Xorg.

I suggest we carry a patch to remove `1cc40dccad76`, or we revert to `117` as the 'stable' 5.15 version.
