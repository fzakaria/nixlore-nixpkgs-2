From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd_image_raspberrypi4: Remove, as planned initially
Date: Fri, 07 May 2021 21:19:07 +0000
Message-ID: <121834.c834787344@nixpkgs.nixlore.dev>
In-Reply-To: <121834@nixpkgs.nixlore.dev>
References: <121834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121834#issuecomment-834787344
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting

> The new 8GB RPi4 contains this HW design change and USB will not work without it.

 - https://lists.denx.de/pipermail/u-boot/2020-June/414411.html

From almost a year ago. On U-Boot's side [everything seems to be in working order](https://patchwork.ozlabs.org/project/uboot/list/?series=&submitter=&state=*&q=Raspberry+Pi+4&archive=both&delegate=). I mean, everything is merged. No work still to be done.

As for the kernel, this sounds like it should be working, and should be working [since 5.8](https://lkml.org/lkml/2020/5/5/998).

Our "non new kernel" build should be LTS 5.10. It's 5.10.32 [on the specific image you've used](https://hydra.nixos.org/build/142590548). Maybe try a [`new_kernel`](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.sd_image_new_kernel.aarch64-linux) variant?
