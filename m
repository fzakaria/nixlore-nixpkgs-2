From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPythonRequirements: init (fixed output pypi fetcher)
Date: Mon, 03 May 2021 14:57:57 +0000
Message-ID: <121425.c831315730@nixpkgs.nixlore.dev>
In-Reply-To: <121425@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425#issuecomment-831315730
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With simpler fetchers it is possible to prefetch items, put them in a cache
(not nix store) and then use them. Here that is not possible.

This is problematic if you want to use say an older nixpkgs, and cannot use
the binary cache.

On Mon, 3 May 2021, 11:12 Domen Kožar, ***@***.***> wrote:

> I can understand the convenience, however, I do not think we should have
> this in Nixpkgs. The problem with this, as well as the Rust and Go examples
> you gave, is that the semantics to fetch the artifacts not trivial is. It
> won't be trivial to put items in a cache, so Nix can then fetch from them.
> For reproducibility this aspect is important as well. It is also the reason
> the Rust and Go functions should be replaced with those that have simpler
> fetching semantics.
>
> There are some topics regarding this on this tracker and on Discourse.
>
> Not sure I follow, what makes it unreproducible? If it's pinned by the
> index date and output hash it should always get the same result and verify
> if that's the case.
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/121425#issuecomment-831131760>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAQHZ37KMZ2OXE3SP4JAKT3TLZSJPANCNFSM436TSUIQ>
> .
>
