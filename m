From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Tue, 23 Aug 2022 17:29:02 +0000
Message-ID: <183051.r1082553236@nixpkgs.nixlore.dev>
In-Reply-To: <183051@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#pullrequestreview-1082553236
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This etils dependency cycle is bad news, but I would really really prefer that we break that dependency cycle at the etils derivation instead of here. A few reasons:
* etils is far smaller, less relied on.
* JAX has a large test suite that is very important
* changing the JAX derivation just with whitespace changes ruins the git blame. OTOH etils is a much smaller and younger derivation
