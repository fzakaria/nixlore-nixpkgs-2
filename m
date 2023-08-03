From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Thu, 03 Aug 2023 11:04:58 +0000
Message-ID: <246577.c1663784170@nixpkgs.nixlore.dev>
In-Reply-To: <246577@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#issuecomment-1663784170
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK: For a moment there I included a patch which touched db and shadow, then I realised that was not a great idea. I've edited the body of the PR and put that in my 'overlay of hacks needed to build nix' instead, motivated by the need to avoid a big rebuild (note this PR is currently targeting master).

I've settled on not making the compiler do `-Wno-error=implicit-function-declaration` by default. Clearly this will need lots of fixes all over nixpkgs over time. grepping around I can see people are already starting to insert it and similar flags in various places.
