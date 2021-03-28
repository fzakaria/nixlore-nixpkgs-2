From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rocm: 4.0.1 -> 4.1.0
Date: Sun, 28 Mar 2021 08:56:30 +0000
Message-ID: <117450.c808867651@nixpkgs.nixlore.dev>
In-Reply-To: <117450@nixpkgs.nixlore.dev>
References: <117450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117450#issuecomment-808867651
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just as a heads up, there [may be issues on Vega 20 hardware](https://www.phoronix.com/forums/forum/phoronix/latest-phoronix-articles/1246716-radeon-rocm-4-1-released-still-without-rdna-gpu-support/page5#post1246937). I only have an RX580, so I don't know if we're hitting this.
> 
> ETA: Right, so there are patches that are yet to make it into a kernel that are needed for ROCm 4.1 on Radeon VII hardware. Users must either stay on ROCm 4.0, or use an older kernel that works with the 4.1 rock-dkms. We do not have updated packaging for the dkms route, but I think the overlay used to support that. It could be revived if there is a need and the kernel patch upstreaming takes much longer.

Thanks for the heads-up! I am not sure how we could best solve this. I guess that people who have Radeon VII hardware could use an older revision of nixpkgs for rocm-opencl-icd.

I am also a bit worried about future testing, since Polaris GPUs are not officially supported anymore, I guess support could break in the future. Does anyone in the Nix ecosystem have a Vega 7nm, Vega 10, or MI100?
