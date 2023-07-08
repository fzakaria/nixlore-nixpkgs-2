From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.{ghc962,ghcHEAD}: minify files in doc output
Date: Sat, 08 Jul 2023 16:15:01 +0000
Message-ID: <242291.c1627391814@nixpkgs.nixlore.dev>
In-Reply-To: <242291@nixpkgs.nixlore.dev>
References: <242291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242291#issuecomment-1627391814
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately `ghcHEAD` is 3309871680 bytes over all its outputs combined, output limit is 3221225472.

This means we'll have to pursue the alternative course of action and patch hadrian to not pass `--hyperlinked` sources to haddock—that is probably least bad to lose and makes up most of the size of the `doc` output.
