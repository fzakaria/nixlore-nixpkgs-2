From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix cross-compilation with CGO_ENABLED=1
Date: Sat, 26 Dec 2020 22:43:21 +0000
Message-ID: <107553.c751403553@nixpkgs.nixlore.dev>
In-Reply-To: <107553@nixpkgs.nixlore.dev>
References: <107553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107553#issuecomment-751403553
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I updated the PR. Do we also need some of the `GOHOSTARCH`, `GOHOSTOS`, `GOARM` that were added there?
> 
> I think we do.

I decided to keep this out of this PR - this might already be autodetected properly, and we can even remove it from the other derivation: https://binx.io/blog/2018/11/25/go-cross-compilation/

Also, I managed to produce some binaries with this that [did run](https://twitter.com/flokli/status/1342810230720241666), and failed to build at all before this PR.
