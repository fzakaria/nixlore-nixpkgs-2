From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swap: fix creation on BTRFS and refactor assertions
Date: Sat, 03 Dec 2022 12:00:14 +0000
Message-ID: <194343.c1336144544@nixpkgs.nixlore.dev>
In-Reply-To: <194343@nixpkgs.nixlore.dev>
References: <194343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194343#issuecomment-1336144544
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius
> 
> > It seems like it's in a good shape, anything left over before merging? Maybe having a backward compat release note in 23.05 ?
> 
> The related code would only be triggered when the swapfile size is different than the size specified in the config.
> 
> * If user uses BTRFS, the service fails on master, but succeeds after this PR.
> * If user uses non-COW filesystems like EXT4, the service succeeds on master, and still succeeds after this PR, just with an extra `chattr`, whose result is ignored.
> 
> I consider this a fix rather than a breaking change.

You convinced me!
