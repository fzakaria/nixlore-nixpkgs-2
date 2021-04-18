From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Remove CONFIG_BLK_DEV_RAM=y (remove /dev/ram* devices)
Date: Sun, 18 Apr 2021 20:52:10 +0000
Message-ID: <119770.c822059369@nixpkgs.nixlore.dev>
In-Reply-To: <119770@nixpkgs.nixlore.dev>
References: <119770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119770#issuecomment-822059369
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Information from https://cateee.net/lkddb/web-lkddb/BLK_DEV_INITRD.html implies, that CONFIG_BLK_DEV_RAM=y was a dependency for CONFIG_BLK_DEV_INITRD in kernels up to `2.6.16` (from 2006). I think that validates my suspicion that this is outdated and unused config.

Also: having it set to `y` instead of `m` makes it impossible to configure any ramdisks (as there is no module that can be loaded or unloaded) - making users stuck with 16x 4MB.
