From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/modules: improve errors for `options`/`config`-mixups
Date: Fri, 23 Jul 2021 14:10:04 +0000
Message-ID: <131205.c885666427@nixpkgs.nixlore.dev>
In-Reply-To: <131205@nixpkgs.nixlore.dev>
References: <131205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131205#issuecomment-885666427
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I already tried to add this in both #98477 and #98761, but @Profpatsch didn't want it

My main problem is that it's relatively easy to (accidentally) write a configuration which results in a `stack overflow` as shown in https://github.com/NixOS/nixpkgs/pull/131205/commits/d844d41666660405c77a6a0177465b2e07d33851.

I don't have much of a problem to implement `toPretty` as an actual Nix-builtin, but until we can use this in `nixpkgs`, we'd still have to use `lib.generators.toPretty`. To me, this seems like an OK tradeoff to eliminate another source of a weird error :)
