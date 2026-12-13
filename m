From: "yangm97" <yangm97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: less footguns
Date: Sun, 13 Dec 2026 00:04:10 +0000
Message-ID: <495581.c7662486269@nixpkgs.nixlore.dev>
In-Reply-To: <495581@nixpkgs.nixlore.dev>
References: <495581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495581#issuecomment-7662486269
X-GitHub-Login: yangm97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213000410.rgWpU2LLW4FmVrp0YgBDuWkXWzCNMUQNS-t_lIPISXY@z>

It should be noted that on ZFS native platforms, the root pool is imported by the kernel itself and there is code in place to specifically skip host id and cache/imported status checks for the root pool. It also skips creating the cache file for root pools.

https://github.com/openzfs/zfs/blob/47e36ce1d587e8048b2a0596c4c95e95a932c99d/module/os/freebsd/zfs/spa_os.c#L173

https://github.com/openzfs/zfs/blob/47e36ce1d587e8048b2a0596c4c95e95a932c99d/module/zfs/spa.c#L4630

https://github.com/openzfs/zfs/blob/47e36ce1d587e8048b2a0596c4c95e95a932c99d/module/zfs/spa_config.c#L519

I understand the intent was to make zfs safer on nixOS, but force importing the root pool is actually the correct behavior. 

Also this change did not come with an export script in the installer image so anyone installing from 26.11 who don't manually export their pool before rebooting will be met with an unbootable system, and if they did not set a root password their systemd-rescue shell would not open, forcing a reboot back into the installer for recovery of the just installed system. Ask me how I know ;)
