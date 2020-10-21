From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc:8.10.2Binary bootstrap for 8.8 on aarch64 (NixOS#97407)
Date: Wed, 21 Oct 2020 06:59:41 +0000
Message-ID: <101214.c713354581@nixpkgs.nixlore.dev>
In-Reply-To: <101214@nixpkgs.nixlore.dev>
References: <101214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101214#issuecomment-713354581
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does "these versions of ghc" refer to ghc-8.8.4 and ghc-8.10.2? Or are you specifically referring to ghc8_10_2Binary?

 This refers to ghc-aarch of any current form. I think a bug fixed in 8.10.1 is the cause of the parallelbuilds segv being demonstrated with build time SEGVs in 8.6.5Binary (and non-Binary for me) which is why I trust that binary to back bootstrap over trying to bring a 8.8Binary in.
 
> If they are experimental (and can have race conditions with parallel builds), then maybe we will have more problems than it is worth having Hydra build and distribute them?

I think it is worth having some official ghc release on aarch64, there are plenty of compilers that have bugs but are better than nothing. For 8.8, I hope it has less problems than 8.6.5, but I don't think it will be easy to quantify without some usage. The objection to moving the default to 8.10.2 is [stackage LTS](https://github.com/NixOS/nixpkgs/issues/97407#issuecomment-709357381).

I will try to address the comments with code comments. I think the libnuma fix is an example of bit rot caused by no bootstrap, when libnuma was added to fix the 8.10.2Binary, resulting binaries were not tested due to the segv and rts now needs to link libnuma on aarch64 binaries.
