From: "abdelq" <abdelq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: compile nvidia-uvm.ko with HMM support
Date: Wed, 14 Jul 2021 21:08:29 +0000
Message-ID: <130153.c880211268@nixpkgs.nixlore.dev>
In-Reply-To: <130153@nixpkgs.nixlore.dev>
References: <130153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130153#issuecomment-880211268
X-GitHub-Login: abdelq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many of the ones failing are due to a missing `asm/kmap_types.h` (mainly with `nvidia_x11_legacy340`) which is unrelated. Others are failing because the kernel version is too new, e.g. `linuxPackages_5_13.nvidia_x11_beta` builds but `linuxPackages_5_13.nvidia_x11` doesn't which is somewhat expected.
