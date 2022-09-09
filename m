From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Fri, 09 Sep 2022 20:10:23 +0000
Message-ID: <187639.c1242414571@nixpkgs.nixlore.dev>
In-Reply-To: <187639@nixpkgs.nixlore.dev>
References: <187639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187639#issuecomment-1242414571
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like `systemd-boot.update` fails, apart from whatever is wrong on aarch64

That one is on me. It's the SMM commit that wrecks havoc in the `make-disk-image` builds. I was at least missing the overall enabling of smm in qemu (`-machine qc35,smm=on,accel=tcg`) but looks like there is something else missing. I guess I'll need to get a debug build of ovmf and get the debug console wired in.
