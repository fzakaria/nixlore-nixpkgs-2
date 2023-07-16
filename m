From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell gio system dependency escalation
Date: Sun, 16 Jul 2023 13:48:47 +0000
Message-ID: <243553.c1637089336@nixpkgs.nixlore.dev>
In-Reply-To: <243553@nixpkgs.nixlore.dev>
References: <243553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243553#issuecomment-1637089336
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://github.com/haskell/cabal/issues/8455. The problem is that Cabal basically re-implements `pkg-config` and tracks libraries that would be needed for static linking in the package db (?) preemptively even though it would be possible to get the same information from `pkg-config` when the need arises. We will almost certainly need to patch `Cabal`, but unfortunately it is not yet clear what direction upstream is going in.

(It should be possible to get a fee for the argv problem by cranking `NIX_DEBUG` up.)
