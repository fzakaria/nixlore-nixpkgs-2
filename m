From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: existing `/etc/sub*id` incorrectly updated by `nixos-rebuild switch` when `users.users.*.subUidRanges` and `users.users.*.subGidRanges` are explicitly set
Date: Sat, 07 Oct 2023 15:08:30 +0000
Message-ID: <155581.c1751734398@nixpkgs.nixlore.dev>
In-Reply-To: <155581@nixpkgs.nixlore.dev>
References: <155581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155581#issuecomment-1751734398
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried again after just deleting `/etc/sub*id` but a bit different (more convenient) use case using `autoSubUidGidRange`:
- I just chose a few `podman` users and set `autoSubUidGidRange = true;`
- for some other users I set `autoSubUidGidRange = false;`

This creates `subids` only for the first group of users as expected, BUT one of them is a system user (`gitlab-runner`) and sure enough has overlapping IDs with a normal user.

An additional system user `isSystemUser = true` with auto UidGid creates an additional overlapping ID.

This is different, I couldn't reproduce the earlier case on current nixos.

So I'll close this for now and file a new bug for the auto ID issue.

https://github.com/NixOS/nixpkgs/issues/259588
