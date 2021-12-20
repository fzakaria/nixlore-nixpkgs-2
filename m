From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does the sdImage builder compress the ext4 image regardless of `sdImage.compressImage`?
Date: Mon, 20 Dec 2021 20:59:32 +0000
Message-ID: <151359.c998264628@nixpkgs.nixlore.dev>
In-Reply-To: <151359@nixpkgs.nixlore.dev>
References: <151359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151359#issuecomment-998264628
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault "regardless of `sdImage.compressImage`".

The way it was implemented initially, it was possible to not compress. Before the zstd work you did, an option `sdImage.compressImage` was added, which defaults to *true*. Your changes always use `true`. AFAICT using `compressImage = config.sdImage.compressImage;` should fix this to work as expected.
