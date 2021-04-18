From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Remove CONFIG_BLK_DEV_RAM=y (remove /dev/ram* devices)
Date: Sun, 18 Apr 2021 19:49:18 +0000
Message-ID: <119770.c822049990@nixpkgs.nixlore.dev>
In-Reply-To: <119770@nixpkgs.nixlore.dev>
References: <119770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119770#issuecomment-822049990
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably should be enabled as a module, rather than disabled.

It is a tristate option.

 - https://github.com/torvalds/linux/blob/f5ce0466dc96326e07b52b8fc170c91bc234beb3/drivers/block/Kconfig#L285-L303

> To compile this driver as a module, choose M here: the module will be called brd. An alias "rd" has been defined for historical reasons.

This way, if this change breaks a user's workflow, it will be only a module away, rather than a kernel rebuild away.

* * *

Quick edit: Oh, this might not be disabling it. A build needs to be looked at. It might automatically be enabled as a module by the kernel config script.
