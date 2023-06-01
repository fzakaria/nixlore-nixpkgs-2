From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11_beta: 530.41.03 -> 535.43.02
Date: Thu, 01 Jun 2023 07:40:51 +0000
Message-ID: <235036.c1571520734@nixpkgs.nixlore.dev>
In-Reply-To: <235036@nixpkgs.nixlore.dev>
References: <235036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235036#issuecomment-1571520734
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we just leave it broken and open an upstream issue?

We should probably ask @NixOS/cuda-maintainers what the impact would be if we release a driver with broken optix support. Because even if nvidia changes the load path to be relocatable it wouldn't fix this specific driver.

It might be possible that the driver actually checks several paths since the binary contains separate strings for "/usr/share/nvidia", "nvoptix" and ".bin", but someone would need to `strace` the library in use to figure out what it is actually probing.
