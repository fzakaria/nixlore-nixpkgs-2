From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Got the error "fatal: reference is not a tree" when using nix-prefetch-git
Date: Wed, 10 Feb 2021 14:38:21 +0000
Message-ID: <91998.c776751598@nixpkgs.nixlore.dev>
In-Reply-To: <91998@nixpkgs.nixlore.dev>
References: <91998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91998#issuecomment-776751598
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just came across this issue after I ran into a similar problem with another repo (https://github.com/jmesmon/illum @ v0.5).  Bit surprised this is closed and reported as fixed, as when I try to run `nix-prefetch-git https://github.com/haskell/haskell-language-server --rev 77c31c37aceb822ceb5b60f11f4933419353c675 --fetch-submodules` I run into the same issue as reported.

I [wrote up a PR][1] that updates `nix-prefetch-git` to fetch the specific object referred to by the hash, which fixes the issue for me.  A bit confused as this issue is closed, can you check/confirm whether you can `nix-prefetch-git` the above repos with current nix-prefetch-git?

[1]: https://github.com/NixOS/nixpkgs/pull/112645
