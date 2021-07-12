From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: add PGO support
Date: Mon, 12 Jul 2021 07:55:46 +0000
Message-ID: <129503.c878057499@nixpkgs.nixlore.dev>
In-Reply-To: <129503@nixpkgs.nixlore.dev>
References: <129503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129503#issuecomment-878057499
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it seems that because Mozilla's CI uses LLVM 11 and rustc 1.51 the PGO data becomes stale when applying it to a build done with LLVM 12 and rustc 1.53. I think more than anything is the newer LLVM version causes code generation to differ greatly invalidating a lot of the data gathered.

The only solution is to match Mozilla's CI compiler versions. Which is what I do with reintroducing rustc 1.51. On a good note firefox-esr seems fine using the compiler version it is at currently so there is no need for another rustc for it, but I am not sure if it is wanted to lug around an older version of rustc just to have Firefox PGO. For me it shows an ~15% improvement on Speedometer, whether this is worth the additional rustc in nixpkgs is really an open question.
