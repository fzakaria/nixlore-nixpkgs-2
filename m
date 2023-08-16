From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It is too easy to feed wrong hash into `fetchpatch`
Date: Wed, 16 Aug 2023 23:38:55 +0000
Message-ID: <249641.c1681400463@nixpkgs.nixlore.dev>
In-Reply-To: <249641@nixpkgs.nixlore.dev>
References: <249641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249641#issuecomment-1681400463
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce but 
`:b pkgs.fetchpatch {url = "https://dwm.suckless.org/patches/steam/dwm-steam-6.2.diff"; sha256 = "1ld1z3fh6p5f8gr62zknx3axsinraayzxw3rz1qwg73mx2zk5y1f";}`
works because nix looks at the hash and sees that there's already a file with the same hash and so won't refetch the file and thus there's no hash mismatch.

You have to use fetchpatch to get the correct `fetchpatch` hash for the file.

So there's probably no bug here.
