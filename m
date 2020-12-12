From: "archseer" <archseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kernel: Switch to ZSTD compression & manual-config.nix improvements
Date: Sat, 12 Dec 2020 10:36:38 +0000
Message-ID: <105777.c743736754@nixpkgs.nixlore.dev>
In-Reply-To: <105777@nixpkgs.nixlore.dev>
References: <105777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105777#issuecomment-743736754
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The levels are not directly comparable though. `zstd` defaults to `3` which compresses both faster and with a better ratio than `gzip -9n`.

Based on [fedora benchmarks](https://fedoraproject.org/wiki/Changes/Switch_RPMs_to_zstd_compression#Comparison_of_compression_algorithms_and_levels) it seems that `10` doesn't yield significantly more savings compared to the extra time spent compressing. (Arch/Fedora packaging uses `19` however, but that's because it's worth the extra build server time).

A few more figures here: https://community.centminmod.com/threads/round-4-compression-comparison-benchmarks-zstd-vs-brotli-vs-pigz-vs-bzip2-vs-xz-etc.18669/
