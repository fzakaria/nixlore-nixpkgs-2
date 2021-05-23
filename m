From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callHackageDirect of package leads to infinite recursion
Date: Sun, 23 May 2021 11:22:16 +0000
Message-ID: <123913.c846546684@nixpkgs.nixlore.dev>
In-Reply-To: <123913@nixpkgs.nixlore.dev>
References: <123913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123913#issuecomment-846546684
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so because a derivation doesn't know if it is requested as a leaf package or as a dependency of something else — of course we could emulate that, but it would cause many unnecessary builds and also prevent many tests we can run from being executed.

I was thinking about using something like `drvSeqL` (as shown in [this talk](https://www.youtube.com/watch?v=5Z7IckV6gao)) to separate tests and the package into two derivations, but this would have other drawbacks and require some pretty significant changes to `cabal2nix`/`hackage2nix`.
