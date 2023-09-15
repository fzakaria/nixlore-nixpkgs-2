From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcuda.so: driver mismatch on nixos-rebuild switch
Date: Fri, 15 Sep 2023 17:11:10 +0000
Message-ID: <255070.c1721597896@nixpkgs.nixlore.dev>
In-Reply-To: <255070@nixpkgs.nixlore.dev>
References: <255070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255070#issuecomment-1721597896
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understood that part, what I'm talking about is the more complex libraries like the vulkan driver which depends on other libraries. 
So if libnvidia-vulkan* depends on `libgbm` and is loaded from boot, but something else is linked with a newer version of mesa which has a different version of `libgbm` then that can cause issues with dynamic loading.

Mind you this exact thing would still happen in my solution when the version of the driver changes, but as long as the version remains the same the nvidia driver closure can be updated in sync with the rest of the system.

Essentially there are two ways the driver can cause issues:
1. If the driver is newer than the kernel module, it stops working.
2. If the driver closure is older than the system closure, it might include conflicting dynamic dependencies.
