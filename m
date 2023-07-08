From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: our gcc-unwrapped expression is illegible
Date: Sat, 08 Jul 2023 20:17:53 +0000
Message-ID: <242336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242336
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi [recently blogged](https://trofi.github.io/posts/289-building-vanilla-gcc-on-nixos.html) (yay rss) about the fact that our gcc expression is... *extremely complex*.  That article gave me more perspective on [this comment](https://github.com/NixOS/nixpkgs/pull/238154#issuecomment-1616444736).

I'd like to start a discussion about trying to get our gcc expression into a state where people can actually understand wtf it is doing.  Since we sadly do not have a mailing list anymore, I guess a github issue is the right venue for
long-form discussion.

I'd like to try to keep this focused on simplifying the *unwrapped* gcc (`pkgs/development/compilers/gcc`).
Our `cc-wrapper` is extremely complex as well, but there are things it needs to do (like [`NIX_CFLAGS_COMPILE`](https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-720647170)) that look ugly but exist for reasons that took the Nix project a long time to learn.  It could use simplification too, but I think the issues there are different and more challenging.  However moving things out of `pkgs/development/compilers/gcc` and into the `cc-wrapper` might be part of simplifying `gcc-unwrapped`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242336
