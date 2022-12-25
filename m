From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.coincurve: 17.0.0 -> 18.0.0
Date: Sun, 25 Dec 2022 22:09:28 +0000
Message-ID: <206150.c1364744978@nixpkgs.nixlore.dev>
In-Reply-To: <206150@nixpkgs.nixlore.dev>
References: <206150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206150#issuecomment-1364744978
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dug a bit deeper. It looks like https://github.com/bitcoin-core/secp256k1/commit/e025ccdf7473702a76bb13d763dc096548ffefba changed the ABI version on purpose. It's not a bug on our side.

libbitcoin has its own fork of [libsecp256k1](https://github.com/libbitcoin/secp256k1) so their package could use that. Or we could patch it.

Regarding Electrum and derivatives, they're missing the `recover` module.
