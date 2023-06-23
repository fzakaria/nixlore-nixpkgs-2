From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-warp: 2023.3.398 -> 2023.3.470
Date: Fri, 23 Jun 2023 10:32:07 +0000
Message-ID: <238421.c1604081782@nixpkgs.nixlore.dev>
In-Reply-To: <238421@nixpkgs.nixlore.dev>
References: <238421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238421#issuecomment-1604081782
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clearer about @drishal's comment, the `unpackPhase` this derivation has is no longer necessary after `dpkg` got a setup hook to automagically handle it in #225504 (and because it uses `rec {}` and `${src}` just overriding `src` is not enough for overriding the derivation)

The manual `unpackPhase` should be removed now, if you'd like to incorporate that change into this PR as well. Thank you for your contribution @devpikachu!
