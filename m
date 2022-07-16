From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC: build with hadrian
Date: Sat, 16 Jul 2022 12:37:00 +0000
Message-ID: <137127.c1186174045@nixpkgs.nixlore.dev>
In-Reply-To: <137127@nixpkgs.nixlore.dev>
References: <137127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137127#issuecomment-1186174045
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed GHC's `make` build system will be gone in GHC 9.6.

Note that my [`ghcs.nix`](https://gitlab.haskell.org/bgamari/ghcs-nix) derivation may serve as a good model. Specifically, there are two parts:

* https://gitlab.haskell.org/bgamari/ghcs-nix/-/blob/master/hadrian-bootstrap.nix builds Hadrian itself using the bootstrapping sources shipped with GHC
* https://gitlab.haskell.org/bgamari/ghcs-nix/-/blob/master/hadrian.nix builds GHC using the Hadrian we previously built
