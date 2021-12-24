From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.jaxlib: refactor to support Nix-based builds
Date: Fri, 24 Dec 2021 12:46:09 +0000
Message-ID: <151909.c1000826275@nixpkgs.nixlore.dev>
In-Reply-To: <151909@nixpkgs.nixlore.dev>
References: <151909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151909#issuecomment-1000826275
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting a build failure on `jax` though: https://gist.github.com/samuela/698702af07f317e9b66135626f3de49c. Something about `libjpeg.so.62`...

Thanks, reproduced and fixed (missing `libjpeg_turbo` dependency), not sure why I haven't seen it before - was mostly focused on testing CUDA version and, possibly, it's pulled in via CUDA in that case? Anyway, should work now - please try again.
