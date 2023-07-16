From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Sun, 16 Jul 2023 21:24:19 +0000
Message-ID: <243619.c1637193399@nixpkgs.nixlore.dev>
In-Reply-To: <243619@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#issuecomment-1637193399
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, have you tried building anything that uses Template Haskell? Last time I tried to get `build,host=x86_64-linux` `target=aarch64-linux` to work using `qemu-user` for Template Haskell, I hit a known GHC bug in their custom linker that caused segfaults. I can dig up the GHC bug link if you like.

That is kind of orthogonal to this PR which gets `build != host, host == target` to work properly (I recall that building with build, host, target distinct is impossible). `-fexternal-interpreter` is something we should still tackle, but it makes more sense to do so in a different context, I'd say.
