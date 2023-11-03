From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using ZFS on desktop with stock kernel is bad experience
Date: Fri, 03 Nov 2023 16:11:12 +0000
Message-ID: <169457.c1792723798@nixpkgs.nixlore.dev>
In-Reply-To: <169457@nixpkgs.nixlore.dev>
References: <169457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169457#issuecomment-1792723798
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually ZFS bug causing [ftruncate](https://www.man7.org/linux/man-pages/man3/ftruncate.3p.html) hangups (affecting everything using sqlite as a database, not just `atuin`) as noted in https://github.com/atuinsh/atuin/issues/952#issuecomment-1537884120 which links to https://github.com/openzfs/zfs/issues/14290

there are 2 "fixes" so far:
1. put the sqlite database files on `tmpfs` and synchronize them (with `litestream`?) to persistent storage as described in https://github.com/atuinsh/atuin/issues/952#issuecomment-1645436046
2. disable `sync` on the dataset holding sqlite database https://github.com/atuinsh/atuin/issues/952#issuecomment-1783676117
