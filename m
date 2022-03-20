From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: 5.2.2 -> 6.0.1
Date: Sun, 20 Mar 2022 17:47:47 +0000
Message-ID: <161115.r915132570@nixpkgs.nixlore.dev>
In-Reply-To: <161115@nixpkgs.nixlore.dev>
References: <161115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161115#pullrequestreview-915132570
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mostly works for my use case, although I just use `repo-add`. There are a bunch of places where the scripts assume certain binaries are in `PATH` (mostly for compression/decompression), but this isn't a new problem. For example, `repo-add` now uses `scripts/libmakepkg/util/compress.sh`, which tries to use various different tools depending on the compression type.
