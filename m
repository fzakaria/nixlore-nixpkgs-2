From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-auditable-cargo-wrapper: don't wrap if cargo-auditable is meta.broken
Date: Thu, 24 Aug 2023 03:56:50 +0000
Message-ID: <250615.c1690957267@nixpkgs.nixlore.dev>
In-Reply-To: <250615@nixpkgs.nixlore.dev>
References: <250615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250615#issuecomment-1690957267
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would appreciate it if you weren't being passive-aggressive in the replies.

I don't see anything aggressive about my replies.

Nixpkgs is [policy-free](https://www.usenix.org/legacy/publications/library/proceedings/lisa04/tech/full_papers/dolstra/dolstra_html/abstract.html) and I want to keep it that way.  My own policy choices are not relevant to that goal.  Every time somebody tries to impose their own policy choices on nixpkgs, the debate takes a predictable path: they try to steer the conversation towards *my* policy choices, and explain why *their* policy choices are better.  It's tedious and distracting, so I refuse to be drawn into it.  Aggression has nothing to do with it.

> Anyway, I don't think we should introduce a `passthru` for this, instead we can just mark `cargo-auditable` as broken

Yes, I've been doing that, which is how I discovered that `cargo-auditable-cargo-wrapper` ignores `cargo-auditable.meta.broken`.

> With this patch

(which causes `cargo-auditable-cargo-wrapper` to check `meta.broken`)

> The following overlay works for me

I'm not excited about further-overloading `meta.broken` (which is already used for too many things), but it's a compromise I'm okay with if it gets you on board.

> I assume you mean `buildRustPackage` instead of `buildRustCrate`?

Yes, thanks for noticing that.
