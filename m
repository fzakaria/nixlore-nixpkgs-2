From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Thu, 19 Aug 2021 14:28:34 +0000
Message-ID: <106574.c901963386@nixpkgs.nixlore.dev>
In-Reply-To: <106574@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#issuecomment-901963386
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> instead of a separate boot pool and root pool, I've been just using an ESP, swap, and zpool, in that order.

My first commit used this approach, however it has a fairly troublesome flaw: autoexpand doesn't work on partitions, and for this image I'd like for autoexpand to work correctly. My first commit created a very ugly hack to *make* it work, but I don't feel comfortable merging like that.

Using two disks, while somewhat inconvenient for our existing tooling, fixes this issue.
