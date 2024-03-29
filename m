From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Fri, 29 Mar 2024 20:20:07 +0000
Message-ID: <243619.c2027699169@nixpkgs.nixlore.dev>
In-Reply-To: <243619@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#issuecomment-2027699169
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Compiling a simple hello world fails because it references the host platform's C compiler

This is because of the aforementioned issue with `cc-wrapper` and `binutils-wrapper`. The C compiler used is the host platform's, but the wrappers use the build platform's bash, causing it to fail.

I have a (potentially hacky) fix in my `ghc-cross-usable` branch. I'm not looking to merge it in this PR as it's a completely unrelated change.
