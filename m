From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Thu, 08 Dec 2022 22:40:13 +0000
Message-ID: <203641.c1343466408@nixpkgs.nixlore.dev>
In-Reply-To: <203641@nixpkgs.nixlore.dev>
References: <203641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203641#issuecomment-1343466408
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the lack of separation of concerns by shoving _filesystem creation duties_ with _disk image creation duties_ in the same expression/derivation is likely to cause issues overall.

There's a technical argument to be made for not producing a lot of garbage in the store. Such images fill up the store quickly, requiring more frequent garbage collection, reducing the utility of the local store as a cache. This gets even worse for CIs, which push build dependencies, including such images, to a persistent cache.
