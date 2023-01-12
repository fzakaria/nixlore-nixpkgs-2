From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubo-migrator: add migration from 12 to 13
Date: Thu, 12 Jan 2023 00:12:33 +0000
Message-ID: <209304.c1379643970@nixpkgs.nixlore.dev>
In-Reply-To: <209304@nixpkgs.nixlore.dev>
References: <209304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209304#issuecomment-1379643970
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this fails because ld-linux.so is missing

From reading what you linked to, it sounds like you ran `ipfs daemon` with a repo, which required a migration. The migration binary `fs-repo-11-to-12` was not in the `$PATH`, so Kubo downloaded it off the internet, which then failed to run. It doesn't surprise me at all that random binaries off of the internet don't work on NixOS because NixOS does not implement the FHS. As such I don't think the downloaded binary not working on NixOS is an issue in Kubo. Please make that clear in the linked issue.
Kubo would not have tried to download a binary if you had put `kubo-migrator-all-fs-repo-migrations` into its `$PATH`. I replaced all the old migrations instead of deleting them to try to prevent such a situation.
Anyways, my comment only mentions `fs-repo-migrations`, which you did not run and so I don't understand what your comment is about. Did I understand something incorrectly?

> not practical, as this will compile go_1_16 = slow

This is not true, everything is still in the cache. To test for yourself:
```sh
git checkout 4c3c80df545ec5cb26b5480979c3e3f93518cbe5
nix-build -A ipfs-migrator
```
I got this commit hash from the list at https://channels.nix.gsc.io/nixpkgs-unstable/history. The timestamp is from a day before Go 1.16 was removed.

> the fix is as simple as ipfs/fs-repo-migrations#163

Thanks, I will try to incorporate this patch into this PR when I have some time.
You only fixed the 10-to-11 and 11-to-12 migrations. What about the older migrations? Can they not be fixed in the same way or would it be more effort?
