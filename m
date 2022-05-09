From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpdk: 21.11 -> 22.03
Date: Mon, 09 May 2022 17:01:31 +0000
Message-ID: <171648.c1121350302@nixpkgs.nixlore.dev>
In-Reply-To: <171648@nixpkgs.nixlore.dev>
References: <171648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171648#issuecomment-1121350302
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

spdk's included submodule is just a [couple of commits ahead of upstream dpdk 21.11](https://github.com/spdk/dpdk/compare/45f04d88ae8fa6217812abdaa623d66b05fc7b6a..4fe04845e51a77dedc32fa9e378af6b35cafaceb).

spdk seems to have a dpdk branch for 22.03, which is currently even with upstream dpdk 22.03: https://github.com/spdk/dpdk/branches

The missing piece is an spdk branch that supports this, I imagine it's hiding somewhere in someone's personal checkout or something... https://github.com/spdk/spdk/branches

So I'll try getting in touch with the spdk team to ask if there's something already out there which we could use. If I don't hear back from them quickly, I'd suggest cherry-picking the CVE fixes to dpdk 21.11 for nixpkgs (CVE-2021-3839 is trivial, CVE-2022-0669 is not, and there's no upstream maintenance release by the looks of it), and postpone this until we have news from spdk. Or we can just break spdk. Opinions welcome :)
