From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uboot: 2023.01 -> 2023.07
Date: Sat, 08 Jul 2023 04:59:09 +0000
Message-ID: <227947.c1626857326@nixpkgs.nixlore.dev>
In-Reply-To: <227947@nixpkgs.nixlore.dev>
References: <227947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227947#issuecomment-1626857326
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey there! I'm doing fun things with uboot 2023.07-rc3 right now and I hit the relative path vs absolute path bug. Is there a reason it can't be hardcoded to `/boot/nixos`? if extlinux.conf is always in `/boot/extlinux` and the path is always `../nixos` then it would seem like that implies it's always in the same location

The `/boot` path may or may not be on the rootfs. So those files may or may not be at `/boot/...` or at `/...`. This is because it may be necessary for some setups (e.g. FDE) to have a separate boot partition to the rootfs.
