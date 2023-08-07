From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems.examples: use four component triples for embedded
Date: Mon, 07 Aug 2023 21:56:58 +0000
Message-ID: <247490.r1566191963@nixpkgs.nixlore.dev>
In-Reply-To: <247490@nixpkgs.nixlore.dev>
References: <247490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247490#pullrequestreview-1566191963
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of pulling the rug out from underneath anybody using these `pkgsCross.*` attributes, let's lay down a new rug and ask them to relocate themselves.

Specifically, let's split your change into three separate steps:

1. Add new `lib.examples.*` entries for the new triples you want.
2. Deprecate the old entries.
3. Remove the old entries.

I have absolutely no problem with # 1; let's do it right now, today.

I'm less easily convinced of 2 and 3, but in any case since this is `lib.*`, which *is the rare part of nixpkgs that is meant to be a stable public interface*, changing things there requires `lib.warn` deprecation cycles anyways, so there's no rush.

We shouldn't pull the rug out from under people using these entries by silently changing their meaning.  If you want to migrate people to new triples, this is the way it has to be done.

(Note: I did not carefully test the exact changes below, because git-hub doesn't let you upload a commit as a suggested change.  If you like this compromise and apply these, give me a chance to test them.)
