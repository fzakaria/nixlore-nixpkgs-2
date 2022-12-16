From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.coincurve: 17.0.0 -> 18.0.0
Date: Fri, 16 Dec 2022 21:03:24 +0000
Message-ID: <206150.c1355604432@nixpkgs.nixlore.dev>
In-Reply-To: <206150@nixpkgs.nixlore.dev>
References: <206150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206150#issuecomment-1355604432
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding Electrum and variants, it seems like the problem is that the secp256k1 derivation now calls its library `libsecp256k1.so.1.0.0` instead of `libsecp256k1.so.0`, which is what Electrum expects. A non-Nix installation of Electrum with libsecp256k1 0.2 does not have this problem, so it looks like a bug on our side.
