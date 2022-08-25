From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcc: fix Hydra builds for bootstrapTools.mips64el-linux-gnuabin32
Date: Thu, 25 Aug 2022 23:35:32 +0000
Message-ID: <185284.c1227857206@nixpkgs.nixlore.dev>
In-Reply-To: <185284@nixpkgs.nixlore.dev>
References: <185284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185284#issuecomment-1227857206
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [This Hydra build](https://hydra.nixos.org/build/188389586#tabs-summary) is the first one to include this PR, so it ought to produce a working bootstrap-files.

Nice: #188334

> Hmm, yes: https://hydra.nixos.org/eval/1777726?filter=mips
> Some failing jobs remain, but those steps probably shouldn't be attempted and "fix" would be by removing them (or something similar).

When I click the link above, I see the failures, all for attrnames of the form `bootstrapTools.${PLATFORM}.bootstrapTools`.

Hydra should *never* attempt to build `bootstrapTools.${PLATFORM}.bootstrapTools` unless `with stdenv; buildPlatform.canExecute hostPlatform`.

Indeed, there are a ton of Hydra failures in this category; I count 17 of them:

https://hydra.nixos.org/eval/1777726?filter=.bootstrapTools&compare=1777572&full=#tabs-still-fail

I'm preparing a PR to fix this.
