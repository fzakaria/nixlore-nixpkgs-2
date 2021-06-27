From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Filesystems type exfat pull in the FUSE driver regardless of native support
Date: Sun, 27 Jun 2021 13:52:21 +0000
Message-ID: <104430.c869167296@nixpkgs.nixlore.dev>
In-Reply-To: <104430@nixpkgs.nixlore.dev>
References: <104430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104430#issuecomment-869167296
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just got bitten by this on `21.05.1205.b72bde7c4a1`.
Both FUSE and native can coexist, but if `mount.exfat` (from the `exfat` package) is in the path, the `mount` utility will prefer it unless called with the `--internal-only` flag (even with `-t exfat`).

As there's no way to disable the `mount.exfat` utility from being built from current exfat, I suggest we switch to `exfatprogs` (I can submit a PR to package this) for applicable kernels.
