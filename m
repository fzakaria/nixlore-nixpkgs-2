From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc94: package builds fail if Requires.private in required pc file are not available in the build environment
Date: Mon, 01 May 2023 19:40:44 +0000
Message-ID: <212192.c1530120787@nixpkgs.nixlore.dev>
In-Reply-To: <212192@nixpkgs.nixlore.dev>
References: <212192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212192#issuecomment-1530120787
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> isn't a good use case for propagatedBuildInputs ?

No. The dependency should *not* need to be propagated when linking dynamically, thus we don't—helping purity. When linking statically, we do propagate the dependency closure, but only then.
