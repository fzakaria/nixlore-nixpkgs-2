From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.vty (cross-compiled)
Date: Sun, 13 Aug 2023 21:51:11 +0000
Message-ID: <248752.c1676471576@nixpkgs.nixlore.dev>
In-Reply-To: <248752@nixpkgs.nixlore.dev>
References: <248752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248752#issuecomment-1676471576
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiling `vty` evidently requires `TemplateHaskell` which requires executing host code via `-fexternal-interpreter`. This is currently not supported by the nixpkgs Haskell infrastructure in a first class way (I believe `haskell.nix` does if you are in a hurry). I've opened #248979 to track this.
