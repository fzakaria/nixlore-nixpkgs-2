From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trival-builders: add pre and post build hooks to runCommandWith
Date: Sun, 20 Nov 2022 20:52:59 +0000
Message-ID: <201844.r1187320157@nixpkgs.nixlore.dev>
In-Reply-To: <201844@nixpkgs.nixlore.dev>
References: <201844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201844#pullrequestreview-1187320157
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The purpose of `buildCommand` is exactly to replace the phases system. Keeping things simple.

If you want phases, you shouldn't only run the _build_ ones, but also _fixup_, and at that point, it's be surprising not to run _unpack_ when `src` is set. Eventually, `runCommand` would become `mkDerivation`, but with many, small, slight breaking changes on the path to get there.

As such I don't think the change in this PR should be merged, but perhaps other things can be done instead?

If calling `mkDerivation` is inconvenient, perhaps we could make improvements to make more things optional / automatic?

I do think the idea of adding the hooks calls is good. What do you think of this proposal to apply this idea to `mkDerivation`?
 - https://github.com/NixOS/nixpkgs/issues/175605
