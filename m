From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs.meta.platforms: restrict to upstream-supported $TARGET_CPUs
Date: Mon, 26 Jun 2023 08:44:40 +0000
Message-ID: <194148.c1606990221@nixpkgs.nixlore.dev>
In-Reply-To: <194148@nixpkgs.nixlore.dev>
References: <194148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194148#issuecomment-1606990221
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amjoseph-nixpkgs Can you provide some more detail on what breaks when building ZFS on platforms other than these five?

It's explained in the comment which this PR added.  See the link to the ZFS source code.

> I've been running ZFS on `armv7l-linux` (cross-compiled from `x86_64-linux`) for ~6 months now. After this PR landed, I patched my nixpkgs to add `isArmv7` to this list. I can also build a minimal ISO with that patch. I'm hoping we can find a more relaxed check.

Great, submit a PR.

The only reason I wrote this PR is that forcibly breaking ZFS on platforms where it won't build is the only way to get a NixOS ISO to build for those platforms, because NixOS forcibly enables ZFS:

https://github.com/NixOS/nixpkgs/blob/e3cbd650f503ffe059cac271b20e47fd6afebcc1/nixos/modules/tasks/filesystems/zfs.nix#L214-L215
