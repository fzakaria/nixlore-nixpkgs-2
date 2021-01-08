From: "jevankovich" <jevankovich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sd-image-*: Use F2FS instead of ext4 for root FS
Date: Fri, 08 Jan 2021 15:47:26 +0000
Message-ID: <106031.c756826878@nixpkgs.nixlore.dev>
In-Reply-To: <106031@nixpkgs.nixlore.dev>
References: <106031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106031#issuecomment-756826878
X-GitHub-Login: jevankovich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### On /boot vs /boot/firmware 

I was unaware of the situation with Rockchip boards. The reason I had to take this step backwards was because U-boot doesn't have drivers for f2fs, so the kernel needs to be on a partition that u-boot can read. The path of least resistance here was to move the kernel onto the fat32 partition.

It's possible f2fs is incompatible with a generic ARM image until (or unless) f2fs support is added to u-boot.

Maybe it makes sense to have a Pi specific f2fs image alongside the generic arm/ext4 image? Extra maintenance burden to keep them both working, though.

Crazy alternative - Have a very minimal image that allows the user to partition the rest of the media as desired so they can choose the appropriate fs for their system. Seems better than having an image for every fs someone could want but I wouldn't have time to take that on.

### On partition expansion as a separate PR

Agreed, I'll pull that together. 

For context as to why I needed to add it in the first place: After root is mounted rw, the f2fs tools were not allowing resizing of the filesystem, so the partition and filesystem had to be grown in stage-1. At least, I think that's what's going on. I'm not exactly clear on the different boot stages.

Could be useful to simplify some of the startup scripts in SD images and may be good for VPS images.
