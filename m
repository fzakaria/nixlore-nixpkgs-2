From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: option to determine SOURCE_DATE_EPOCH in fetchers
Date: Thu, 21 Nov 2024 20:54:52 +0000
Message-ID: <256270.c2492310370@nixpkgs.nixlore.dev>
In-Reply-To: <256270@nixpkgs.nixlore.dev>
References: <256270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256270#issuecomment-2492310370
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> some people mentioned that a possible downside of this change is that it means fetching the same source from different places (e.g. from a tarball or from version control) now would produce a different output/hash. I suspect this "par for the course" because this is _already_ the case in the majority of situations, especially when passing non-default options to various fetchers - but it might be good to double-check that is indeed the case.

Even if it is the case, I'd prefer if we worked to *reduce* reliance on this pattern. It's commonly(?) used to gather e.g. git hashes too.

IMHO a better solution would be to record the timestamp in the Nix expressions (or a JSON) and have the automated updater populate it. This moves the impure timestamp logic into the updater which IMHO is where it belongs. We'd also have access to such values at the expression level without IFD that way.

I'd be fine if we moved on with this pattern for now though and migrated to more ideal patterns when the surrounding infrastructure can support it. We'd need some sort of standard updater framework/API for packages to use for my idea to be practical.
