From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sat, 18 Sep 2021 13:07:51 +0000
Message-ID: <130441.c922274183@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-922274183
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm surprised this is a problem. I was under the impression that absolutely no Haskell stuff built with pkgsMusl recently

Niklas fixed a regression, the binary GHC started to segfault with musl due to a new ABI incompatibility. 20.05 was a long time ago and any number of things could have changed in upstream projects as well as nixpkgs. It doesn't really help that `pkgsMusl` tends to be a less tested codepath in nixpkgs as well.

integer-simple probably should work, it's just a matter of working out what the build system is doing. I think Niklas had a sound theory what the problem was and it may or may not be easy to fix.
