From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.vty fails with pkgsStatic due to terminfo dependency
Date: Mon, 25 Jul 2022 17:05:09 +0000
Message-ID: <182785.c1194360940@nixpkgs.nixlore.dev>
In-Reply-To: <182785@nixpkgs.nixlore.dev>
References: <182785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182785#issuecomment-1194360940
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report! This is a genuine issue with the cross package sets. They erroneously believe `terminfo` is a core library (which it usually is), but it is [disabled for GHC cross compilers](https://gitlab.haskell.org/ghc/ghc/-/blob/ghc-9.0/mk/flavours/perf-cross.mk#L10).

Should be an easy fix though.
