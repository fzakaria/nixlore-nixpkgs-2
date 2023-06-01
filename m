From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11_beta: 530.41.03 -> 535.43.02
Date: Thu, 01 Jun 2023 11:04:39 +0000
Message-ID: <235036.c1571839250@nixpkgs.nixlore.dev>
In-Reply-To: <235036@nixpkgs.nixlore.dev>
References: <235036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235036#issuecomment-1571839250
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what the impact would be if we release a driver with broken optix support

Frankly, I don't think @NixOS/cuda-maintainers have done pretty much anything to support optix yet, it's been a blindspot. In this sense, I guess we wouldn't consider it a major regression if optix broke...

That said, the least we could do before merge is e.g. verify that something like Blender+optix works on NixOS with this driver. Annoyingly, we can only do this manually atm.

> libcuda, OpenCL and nvenc/nvdec depend on the new ...
> see if it tries to load the openssl1_1 version and crashes. 

I'm more concerned with this one, because "libcuda used to work" and we'd want to maintain that invariant


Personally, I can and would be happy to look into testing both, but only could start next week

> Can we just leave it broken and open an upstream issue? I think nvidia do want to support installing drivers into nonstandard locations (as with CUDA)

I guess? I also don't see what is the harm in merging the current potentially-broken best-effort solution (for optix), compared to leaving it a known broken.

But say, did you have any particular channel in mind, to contact "upstream"? I'm thinking maybe `NVIDIA/open-gpu-kernel-modules`, idk if it's appropriate
