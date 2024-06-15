From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC unusable on darwin when linking against `-libc++`
Date: Sat, 15 Jun 2024 12:33:02 +0000
Message-ID: <149937.c2169483053@nixpkgs.nixlore.dev>
In-Reply-To: <149937@nixpkgs.nixlore.dev>
References: <149937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149937#issuecomment-2169483053
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like we can do one of four things:

* Wait for GHC upstream to introduce a workaround upstream. In principle there is nothing wrong with what we do, it's just a quirk of the C compilers in question that they don't check whether the file they find is a library or not. See <https://gitlab.haskell.org/ghc/ghc/-/issues/23138>.
* Try fixing this behavior in clang.
* #317224
* Somehow patch the package db entry of `system-cxx-stdlib` for the GHC versions that have it.
