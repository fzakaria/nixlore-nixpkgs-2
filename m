From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 does not boot with latest kernel from 21.05
Date: Wed, 09 Feb 2022 08:06:25 +0000
Message-ID: <142848.c1033465663@nixpkgs.nixlore.dev>
In-Reply-To: <142848@nixpkgs.nixlore.dev>
References: <142848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142848#issuecomment-1033465663
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am closing this issue now, since 21.05 is EOL already and using an image from [21.11](https://hydra.nixos.org/job/nixos/release-21.11/nixos.sd_image.aarch64-linux), specifically from this hydra job: https://hydra.nixos.org/build/166834053 works without problems:
```console
$ nix-shell -p pv zstd
$ curl --silent -L https://hydra.nixos.org/build/166834053/download/1/nixos-sd-image-21.11.335838.11a998f6cbb-aarch64-linux.img.zst \
  | unzstd \
  | pv --wait \
  | sudo tee  /dev/mmcblk0 > /dev/null
```
@aflatter I suggest to open a new issue for your problem, since I am using a Pi 3 B and yours is a 3 B+ and what we are seeing are totally different symptoms.
