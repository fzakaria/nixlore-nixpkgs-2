From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/all-hardware: move sunxi modules to aarch32
Date: Thu, 14 Oct 2021 23:14:04 +0000
Message-ID: <141432.r780334883@nixpkgs.nixlore.dev>
In-Reply-To: <141432@nixpkgs.nixlore.dev>
References: <141432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141432#pullrequestreview-780334883
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

They are available in `arm64` (in kernel parlance).

Are you building with `linux_rpi4`? In that case it's because they haven't been enabled in the config. (A common issue.)

If you're building against the default mainline NixOS kernel, then there's a regression somewhere for the kernel config that disables it.

Hydra builds are still going strong:

 - https://hydra.nixos.org/job/nixos/trunk-combined/nixos.sd_image.aarch64-linux
 - https://hydra.nixos.org/job/nixos/trunk-combined/nixos.sd_image_new_kernel.aarch64-linux

Example log for aarch64:

 - https://hydra.nixos.org/build/155863853/nixlog/3
