From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: disable redundant scheduler
Date: Sun, 20 Aug 2023 08:15:44 +0000
Message-ID: <250308.rc1299332588@nixpkgs.nixlore.dev>
In-Reply-To: <250308.patch.5dcaeac10444@nixpkgs.nixlore.dev>
References: <250308@nixpkgs.nixlore.dev> <250308.patch.5dcaeac10444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250308#discussion_r1299332588
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix

> Thanks. The scheduler bit here was for some legacy functionality which was used to largely disable the IO scheduler since ZFS has it's own (only allow front and back merges). However, this functionality was removed a while ago since it was hard to support and users were encourages just to write a udev rule is they wanted to change the default scheduler.

https://github.com/openzfs/zfs/pull/11838#pullrequestreview-629473650

https://github.com/openzfs/zfs/commit/04344d5bc33e455200413ef5f4da95722f23ba6d


It does not appear to affect the need to set this rule because people are still having the issue this PR fixes.
