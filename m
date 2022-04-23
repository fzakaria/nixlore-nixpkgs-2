From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate deduplication to reduce storage and transfer
Date: Sat, 23 Apr 2022 16:20:29 +0000
Message-ID: <89380.c1107529196@nixpkgs.nixlore.dev>
In-Reply-To: <89380@nixpkgs.nixlore.dev>
References: <89380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89380#issuecomment-1107529196
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think sth. exploiting the structure of NAR files for intelligent chunking would be beneficial for our use case. Maybe the ideas behind zsync could be adopted to zstd, then a client could create a NAR of `store/hash1-xyz` on the fly and `zsync` to obtain the necessary chunks for the compressed NAR of `store/hash2-xyz`. Aside from the compression (zstd vs. xz) this would be fully backward compatible.
In many cases (especially mass-rebuilds) the diffs will be very small, mostly store paths, so a more customized protocol should probably first normalize NARs by extracting store paths to ease diffing.
