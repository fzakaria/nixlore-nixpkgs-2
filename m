From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: mitigate data loss issues when resuming from hibernate
Date: Wed, 28 Dec 2022 14:09:47 +0000
Message-ID: <208037.c1366680370@nixpkgs.nixlore.dev>
In-Reply-To: <208037@nixpkgs.nixlore.dev>
References: <208037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208037#issuecomment-1366680370
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! I also looked into this problem about half a year ago (after realizing that it was probably what corrupted my root pool on a good SSD another half year earlier), and I am pretty sure your solution should fix the issue. [I solved it](https://github.com/NiklasGollenstede/nix-wiplib/blame/master/modules/fs/zfs.nix.md#L121-L145) (in my host config, not in nixpkgs) by duplicating the resume logic as an early `postDeviceCommands` (which probably breaks resume from LUKS encrypted swap?, haven't really tested it yet).

Your solution is definitely more elegant. It should probably be considered (and documented as) a potentially breaking change. Both the stage 1 script and ZFS's integration are pretty (legacy-) messy, and this does probably not improve that situation.

This should probably come together with removing / defaulting to true `boot.zfs.allowHibernation`. But only after having tests that:
* show that the issue exists before this patch
* and that it is solved with it.
