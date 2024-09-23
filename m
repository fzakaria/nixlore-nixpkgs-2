From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: use lib.systems.equals for crossSystem
Date: Mon, 23 Sep 2024 20:32:18 +0000
Message-ID: <254763.c2369322347@nixpkgs.nixlore.dev>
In-Reply-To: <254763@nixpkgs.nixlore.dev>
References: <254763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254763#issuecomment-2369322347
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get this change. If `crossSystem` is passed, we should cross compile always. It makes it even weirder that you can have native cross, but just if the platform set is different in a way you'd ordinarily wouldn't even consider a different platform (`pkgsLLVM`, `pkgsStatic`).

I also thought we had the long term goal of making native compilation being the same as cross compilation, i.e. always cross compiling. If we can't even trigger the “native cross” code path anymore due to this check, it's sort of hard to do any work towards it or play around with it.
