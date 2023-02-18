From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Aarch64 SD images missing pi-zero-2.dtb file require to boot.
Date: Sat, 18 Feb 2023 00:05:09 +0000
Message-ID: <216886.c1435409680@nixpkgs.nixlore.dev>
In-Reply-To: <216886@nixpkgs.nixlore.dev>
References: <216886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216886#issuecomment-1435409680
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try the [new_kernel variant](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.sd_image_new_kernel.aarch64-linux) of the SD image? It should have the DTB which was [added](https://github.com/torvalds/linux/commit/eae8273f9bddc5c5dd466fdc6ced852f08e8f36c) in 5.18. The Hydra images use the mainline kernel, and `linux-rpi.nix` carries the RPi Foundation kernel. Alternatively, you can try [this expression](https://github.com/NixOS/nixpkgs/pull/156005#issue-1110028680) if you want to use the Foundation kernel.
