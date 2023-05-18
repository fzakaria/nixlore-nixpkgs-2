From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-repart: enable creating root partition
Date: Thu, 18 May 2023 16:53:31 +0000
Message-ID: <232533.r1433080271@nixpkgs.nixlore.dev>
In-Reply-To: <232533@nixpkgs.nixlore.dev>
References: <232533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232533#pullrequestreview-1433080271
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My only concerns are the `escapeSystemdPath` thing and another thing I just realized. We definitely don't want it looking at the config files in `/sysroot/etc/repart.d` before activation because those could be out of date. So the `after = ["sysroot.mount"];` should almost certainly be `after = ["nixos-activation.service"];` That should also be added to requires.

Also, FYI, it's generally a little more convenient / appropriate to use `systemd.services.foo.after` rather than `systemd.services.foo.unitConfig.After` (same goes for `requires`). This makes it easier to add to with the nixos module system. Not a big deal though.
