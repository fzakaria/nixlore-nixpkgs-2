From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kernel: Switch to ZSTD compression & manual-config.nix improvements
Date: Sat, 12 Dec 2020 14:00:51 +0000
Message-ID: <105777.c743760608@nixpkgs.nixlore.dev>
In-Reply-To: <105777@nixpkgs.nixlore.dev>
References: <105777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105777#issuecomment-743760608
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep in mind that they're compressing a 4.7GiB cpio in those tests. My `/run/current-system/initrd` is ~16M (compressed).

Level 10 does yield a ~10% reduction over 3 according to your links and the [squashfs benchmark](https://quixdb.github.io/squash-benchmark/unstable/) shows similar results. It does fall off dramatically from 10-15 though and anything higher is way to slow and outclassed by lzma and others.

The Fedora benchmark's ~10MiB/s is rather slow compared to the squashfs benchmark's 10y/o mid-range laptop's ~28MiB/s but even that'd only take a few seconds for a few dozen MiB large initrd which is still acceptable and worth it for 10% space savings IMO.  
These space savings actually matter here; I have run out of space in boot partitions multiple times with NixOS due to old generations and I can't resize it with my setup. I imagine many of us might be in similar situations.
