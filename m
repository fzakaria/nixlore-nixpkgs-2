From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia: driver/library version mismatch
Date: Thu, 20 Jul 2023 16:26:09 +0000
Message-ID: <138943.c1644228017@nixpkgs.nixlore.dev>
In-Reply-To: <138943@nixpkgs.nixlore.dev>
References: <138943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138943#issuecomment-1644228017
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify, unless I'm mistaken the message "driver/library version mismatch" means there's a divergence between `libcuda.so` and the kernel module (usually `nvidia.ko`, nvidia jetsons being the exception).

> `hardware.nvidia.package = pkgs.linuxPackages_5_13.nvidia_x11`

This is usually accessed through `config.boot.kernelPackages` to avoid precisely the sort of drift you must be observing, e.g. `hardware.nvidia.package = config.boot.kernelPackages.nvidia_x11`. I'm not sure if this would've helped you though

Have you had any luck with this issue so far?
