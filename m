From: "rcerc" <rcerc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_PATH not set after upgrade to 21.11 / 2.4 (single-user installation on ArchLinux)
Date: Fri, 28 Jan 2022 03:35:24 +0000
Message-ID: <149791.c1023855424@nixpkgs.nixlore.dev>
In-Reply-To: <149791@nixpkgs.nixlore.dev>
References: <149791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149791#issuecomment-1023855424
X-GitHub-Login: rcerc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So does this mean that it is not using the default from https://github.com/NixOS/nix/blob/master/src/libexpr/eval.cc#L2264 when `NIX_PATH` is not set? Or is it `restrictEval` and/or `pureEval` causing the default to be empty?

@steinybot, in the case that `NIX_PATH` is set, the default returned by `getDefaultNixPath` is not used. On [src/libexpr/eval.cc:2261](https://github.com/NixOS/nix/blob/f05fefcd0306a8d24f42da52b1e8ea49e4b4c8d0/src/libexpr/eval.cc#L2261), the Nix path is overridden (the default is ignored) by the environment variable if it was set.

> I'm completely new to Nix and this threw me off a bit. I ended up setting `NIX_PATH` to the same as the default ought to be when it is not set. Seems like this is ought to be unnecessary.

I am not so familiar with Nix either, so I could be misunderstanding its internals. It might be possible to modify applications that use Nix so `NIX_PATH` can be left unset and the built-in default be used though.
