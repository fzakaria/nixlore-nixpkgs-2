From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonotic: fix a couple of bugs
Date: Wed, 10 Jun 2020 07:11:53 +0000
Message-ID: <90019.c641779911@nixpkgs.nixlore.dev>
In-Reply-To: <90019@nixpkgs.nixlore.dev>
References: <90019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90019#issuecomment-641779911
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Freetype is not marked missing via ldd. Will it help to supply it as build input, or is there some type of compile flag to include it?

Yeah, xonotic is somewhat special in that it looks up quite a few libraries at runtime and not at linktime. You need to actually play the game to notice the missing libraries ;) freetype as well as quite a few others need to be available as buildInput AND additionally pathElf'ed in as --needed.

>
> How to build source/d0_blind_id? is the key available in the source so we can just copy it?
>

d0_blind_id gets built normally by the shipped Makefile.

The public key is copied in the installPhase in my PR.

> I would like to stay with a build from source, and also don't include the xonotic data in the cache because it would get massive.

The derivation in my PR _is_ a build from source. I'm using the Makefile shipped with the release zip (which ships the source as well). try with

`
nix-build -E 'with import &ltnixpkgs&gt {}; pkgs.callPackage ./default.nix {}'
`

I understand your point now about the storage space in the cache if the data is included. I will look and transfer my changes over to the original package later today then.
