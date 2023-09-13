From: "blurgyy" <blurgyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to rebuild on Raspberry PI4 b+, caused by `bootloader` related options, after recently upgraded
Date: Wed, 13 Sep 2023 17:54:09 +0000
Message-ID: <173948.c1718069205@nixpkgs.nixlore.dev>
In-Reply-To: <173948@nixpkgs.nixlore.dev>
References: <173948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173948#issuecomment-1718069205
X-GitHub-Login: blurgyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding my experience here if anyone faces similar problems.

I'm configuring a webcam for my rpi4b, after powering off the pi, connecting the ribbon cable to the CSI port, then booting the pi, I found no related entry in `dmesg`.  I tried enabling many options from the nixos-hardware repository, but only to add some other video devices like `/dev/video10` that seem to be in charge of hardware accelerated video encoding/decoding.  I found this page https://nixos.wiki/wiki/NixOS_on_ARM/Raspberry_Pi#Camera that claims `start_x=1` and `gpu_mem=256` are necessary for the webcam to work on the raspberry pi, but the example there is for pi3.  After trying with setting `boot.loader.raspberryPi.version = 4`, I came to this issue.

If uboot is enabled by setting `boot.loader.raspberryPi.uboot.enable = true`, it complains `error: U-Boot is not yet supported on the raspberry pi 4`.  I added the two lines to the config.txt located in the FIRMWARE partition (NOT mounted at `/boot`), after rebooting the pi, webcam device is finally shown as `/dev/video0`.

I wonder why nixpkgs claim that "it never worked on the raspberry pi 4 family"? https://github.com/NixOS/nixpkgs/blob/0987c80f48b63cfa0e9a12aafd99474079495ae5/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix#L129-L136
I only seem to be able to get the webcam working if I directly edit the `config.txt` under the FIRMWARE partition, is there a way to make it work in the nix way?  If not, why is this option deprecated and even going to be removed?
