From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6.1 -> 1.7
Date: Sat, 15 Jan 2022 13:47:20 +0000
Message-ID: <151902.c1013685342@nixpkgs.nixlore.dev>
In-Reply-To: <151902@nixpkgs.nixlore.dev>
References: <151902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151902#issuecomment-1013685342
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think Pixman should be fine for now. We needed `WLR_RENDERER_ALLOW_SOFTWARE` before so that wasn't ideal either.

For other renderers we should look into getting proper hardware acceleration to work:

https://github.com/NixOS/nixpkgs/blob/02a162f479aa17a90212acc613c1117a25170d0e/nixos/tests/sway.nix#L20-L23

I wouldn't consider it a high-priority TODO but feel free to have a look at it if someone has time and motivation.

IIRC it might at least require changes to Mesa as well since we currently don't even build VirGL by default (I enabled it once but it still wasn't enough - maybe that's changed though). For Vulkan there's also Venus now (https://docs.mesa3d.org/drivers/venus.html) but it requires Vulkan support from the host driver (so not appropriate for our VM tests; plus there are a lot of other requirements that we cannot satisfy).
Another problem might've been that 3D acceleration with QEMU requires the `-sdl` (`-display sdl,gl=on`) flag while our VM tests run headless. Anyway, not sure how the current situation looks but I definitely had 3D hardware-acceleration working with QEMU/KVM on NixOS (but that wasn't a headless setup).

In the end hardware acceleration might not be possible on a headless setup yet.
