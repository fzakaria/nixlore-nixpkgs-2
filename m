From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] cryptopp: 8.2.0 -> 8.4.0
Date: Mon, 25 Jan 2021 19:18:29 +0000
Message-ID: <110795.c767050588@nixpkgs.nixlore.dev>
In-Reply-To: <110795@nixpkgs.nixlore.dev>
References: <110795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110795#issuecomment-767050588
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `scylladb` package was broken before this patch. Should we also backport 88033a4862c1eb55929b8a4163da2137f377e6af?

For `python27Packages.pycryptopp` I'm not sure what the right play is. The pycryptopp seems to be more or less abandoned (no Python 3 compat, no development activity upstream) so it might needs some work to be compatible.

Backporting only the security fix to limit the chances of breaking the `pycryptopp` package might also not that easy. A partial patch is available at https://github.com/weidai11/cryptopp/issues/869#issuecomment-520124657 it seems that to have the full fix (and the fix for the regression introduced by the fix) we need at least:
 * https://github.com/weidai11/cryptopp/commit/c9ef9420e762b91cc06463d349cf06e04c749b9d
 * https://github.com/weidai11/cryptopp/commit/0ded32192e076de0aed888a451fa355f6c851b5c
 * https://github.com/weidai11/cryptopp/commit/5ae70e22b93fd14e1082a8fd2c0927c700b168b8
 * https://github.com/weidai11/cryptopp/commit/f3dd3d25592ceb688d2b32475f72118222869516
 * https://github.com/weidai11/cryptopp/commit/04b2a20c5da517672173a9102b0d3fbda8b44b42
