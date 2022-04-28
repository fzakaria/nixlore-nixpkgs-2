From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nvidia: fix /dev/nvidia* devices minors
Date: Thu, 28 Apr 2022 09:30:05 +0000
Message-ID: <170695.c1111972568@nixpkgs.nixlore.dev>
In-Reply-To: <170695@nixpkgs.nixlore.dev>
References: <170695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170695#issuecomment-1111972568
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked into Ubuntu's solution, they assume that minors always get assigned from 0 up to the number of NVidia GPUs (not inclusive): https://github.com/NVIDIA/ubuntu-packaging-nvidia-driver/blob/df92087d3c818388f56cce10714626fda9625e11/debian/device-create/ub-device-create.c#L605. I guess this assumption can be broken, e.g. if GPU falls off the bus (which happens sometimes with NVidia GPUs) and then reappears in system.

NVidia's documentation suggests calling some NVidia user-space components and provide SUID `nvidia-modprobe` (which accepts device minor as an argument), so user-space components can call it when device nodes are not created: http://download.nvidia.com/XFree86/Linux-x86_64/510.60.02/README/faq.html#devicenodes. I don't like the idea of having SUID binary for creating device nodes, and we still would be required to call something else (like `nvidia-smi`).

I will look into other devices' majors and minors and fix them if necessary.
