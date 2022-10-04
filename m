From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac: build with cmake, fixes cross compilation
Date: Tue, 04 Oct 2022 17:08:24 +0000
Message-ID: <193886.c1267306203@nixpkgs.nixlore.dev>
In-Reply-To: <193886@nixpkgs.nixlore.dev>
References: <193886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193886#issuecomment-1267306203
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, even with b8a03cec225e78bb112c66836fc85720801cb377, there is a significant difference ... the binary is about 3% larger, and when I measure a `perf stat` of `flac --test`, it executes about 8% more instructions. (Using instructions now instead of wall time because it is more stable, in wall time, the old version is 1.05 ± 0.02 times faster on my machine.)

Is there an easy way to trace the compiler invocations, so we can see which flags get passed?
