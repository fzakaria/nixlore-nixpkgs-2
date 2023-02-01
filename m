From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib/licenses: default is too permissive
Date: Wed, 01 Feb 2023 01:25:33 +0000
Message-ID: <209364.c1411312982@nixpkgs.nixlore.dev>
In-Reply-To: <209364@nixpkgs.nixlore.dev>
References: <209364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209364#issuecomment-1411312982
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The big problem I see here is that it would require intermediate derivations to be explicitly marked as free, even when they don't produce anything copyrightable, and this would be quite a lot of overhead and not really be meaningful.  You'd have to either add a `meta.license` to every `runCommand` invocation, or you'd have to make the trivial builders like `runCommand` have their own default, which feels even worse to me than the current situation.

And while the legal default might be "all rights reserved", that doesn't make sense as the default for Nixpkgs, because we couldn't package any "all rights reserved" work in the first place.  So there's no situation in Nixpkgs where that default would be accurate, whereas most stuff is Nixpkgs _is_ free.
