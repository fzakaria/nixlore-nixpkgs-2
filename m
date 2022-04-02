From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Disk quota module
Date: Sat, 02 Apr 2022 19:05:31 +0000
Message-ID: <166575.r929595407@nixpkgs.nixlore.dev>
In-Reply-To: <166575@nixpkgs.nixlore.dev>
References: <166575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166575#pullrequestreview-929595407
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

having four options that are actually a 2x2 matrix suggests there might be a better way to organise this. `quota.«fs».limits.{blocks,inodes}.{soft,hard}` might be better.

for reasons of quotas actually being tied to filesystems and not to directories that may no longer correspond to a filesystem if a mountpoint changes, quotas *really* shouldn't be separated from filesystems like this. it doesn't make review much easier, but it does introduce a ton of failure points.

can't really say whether adding a generic quota module is even a good idea. xfs for example has more quota options available (and xfs project quotas already exist, in `programs` of all places).
