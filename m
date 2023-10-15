From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc*Binary: fix globbing
Date: Sun, 15 Oct 2023 12:56:04 +0000
Message-ID: <260410.r1678790435@nixpkgs.nixlore.dev>
In-Reply-To: <260410@nixpkgs.nixlore.dev>
References: <260410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260410#pullrequestreview-1678790435
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We actually need to check for

- `"$out"/lib/ghc-*/lib/package.conf.d` (hadrian) and
- `"$out"/lib/ghc-*/package.conf.d` (make)

and use whichever exists, since there is a mix between what was used to build the bindists here.
