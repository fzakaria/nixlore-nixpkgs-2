From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-repart: enable creating root partition
Date: Thu, 18 May 2023 22:31:23 +0000
Message-ID: <232533.c1553741539@nixpkgs.nixlore.dev>
In-Reply-To: <232533@nixpkgs.nixlore.dev>
References: <232533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232533#issuecomment-1553741539
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, FYI, it's generally a little more convenient / appropriate to use `systemd.services.foo.after` rather than `systemd.services.foo.unitConfig.After` (same goes for `requires`). This makes it easier to add to with the nixos module system. Not a big deal though.

Good to know, changed it accordingly.

> We definitely don't want it looking at the config files in `/sysroot/etc/repart.d` before activation because those could be out of date.

This shouldn't be an issue in the initrd since the config files are now baked into the initrd and we tell `systemd-repart` explicitly to look for the configs in the initrd with `--definitions`. It will not try to look for them elsewhere.

However in userspace, this might be an issue. I added the ordering there.
