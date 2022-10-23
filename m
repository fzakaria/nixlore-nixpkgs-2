From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perf: Remove the quadratic behavior in haskellPackages.ghcWithPackages
Date: Sun, 23 Oct 2022 21:49:23 +0000
Message-ID: <194391.c1288208641@nixpkgs.nixlore.dev>
In-Reply-To: <194391@nixpkgs.nixlore.dev>
References: <194391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194391#issuecomment-1288208641
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacekitteh

* `ghc ? pkgs.haskell.packages.ghc924` introduces the `ghc` name into the scope statically… 
* …which takes precedence over dynamic resolution via `with`. Specifically `with ps; [ /* … */ ghc ]` will then evaluate to effectively `[ haskell.packages.ghc94 ]` which of course lacks an `outPath` attribute.
