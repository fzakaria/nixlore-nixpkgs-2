From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] borgbackup: 1.2.2 -> 1.2.3
Date: Thu, 05 Jan 2023 15:04:09 +0000
Message-ID: <207631.c1372332605@nixpkgs.nixlore.dev>
In-Reply-To: <207631@nixpkgs.nixlore.dev>
References: <207631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207631#issuecomment-1372332605
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the revert should probably point to https://github.com/borgbackup/borg/commit/8ddfd94f0904449175151faed67f9640710b6454 (the backport of these changes to the 1.2-maint branch) rather than https://github.com/borgbackup/borg/commit/05997e2867b2abb826abf9e9a564e288302bce8c and https://github.com/borgbackup/borg/commit/cc0ad321dc32b78ce2f2f625ae91040fddf3fd8c (which are on the master/2.0 branch). Same changes, though.

Though I didn't see a test failure, even without the patch reverted (nixos 22.11, x86_64-linux, btrfs). It's pretty weird that you got os.path.getsize() == 0

I wonder if there's some connection to cpython version here, maybe https://github.com/python/cpython/issues/83499? / https://github.com/python/cpython/pull/93874?
