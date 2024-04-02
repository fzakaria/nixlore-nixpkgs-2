From: "programotuojes" <programotuojes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.nvidia.powerManagement.enable causing system suspend not to work
Date: Tue, 02 Apr 2024 19:29:25 +0000
Message-ID: <254614.c2032946937@nixpkgs.nixlore.dev>
In-Reply-To: <254614@nixpkgs.nixlore.dev>
References: <254614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254614#issuecomment-2032946937
X-GitHub-Login: programotuojes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem only occurs when using the open kernel module for NVIDIA

Thanks to you, I also made a discovery. Despite not using the open kernel module, I experienced the same symptoms. Turns out it was due to me using an older driver version - 535.129.03 (referenced through `config.boot.kernelPackages.nvidiaPackages.production`). The newer one (545.29.02) works fine. I made this change, because on the newer version screen brightness control does not work. I guess I'll just have to choose the lesser of the two devils.

> Maybe there should be a check that `open` and `powerManagement.enable` are not enabled at the same time.

This bug occurs when using Plasma with Wayland. A check would be overkill IMO, though it would be nice to have it at least mentioned in the option's description. But even that's probably not worth it, as per https://github.com/NVIDIA/open-gpu-kernel-modules/issues/472#issuecomment-1918464628, the fix is being actively worked on. Hopefully it's fixed in the near future.
