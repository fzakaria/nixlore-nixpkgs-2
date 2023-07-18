From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Tue, 18 Jul 2023 17:48:43 +0000
Message-ID: <237439.c1640686296@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#issuecomment-1640686296
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil I did read it carefully, your code is doing (726 + 1) (number of shards + 1) readdir(2) syscalls just to get all the package names, then you generate `2 * number_of_packages - 1` intermediate structures (number_of_packages 1-element attrsets + number_of_packages / 2 2-element attrsets + number_of_packages / 4 4-element attrsets, and so on) to produce the resulting attrset by binary merging from single-element attrsets. How much memory is that? With 17305 total non-alias top-level attribute names as mentioned in the RFC, and, disregarding attr keys and values, assuming nix simply manipulates pointer pairs, that's 16 bytes per package attribute, so the resulting attrset is ~270K, since each "level" of intermediate attrsets sums to the same things and log2(17305) is ~14.0789, this gives ~3.71M of intermediate structures to generate ~270K of data, so you are under-performing at least  (16 * 14.0789 - 1) ~= 224 times in memory spent on storing attrset key-value pairs alone. There's also time spent merging attrsets, memory spent on generated closures...

My point is that you could just generate and dump the resulting attrset into a plain `.nix` file like I did in #50643 and have it read into memory with a handful of read(2) syscalls, no computation needed.
