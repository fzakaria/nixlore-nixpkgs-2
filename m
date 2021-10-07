From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: avoid sorting on store paths (fix CA stability)
Date: Thu, 07 Oct 2021 12:37:52 +0000
Message-ID: <140619.c937751471@nixpkgs.nixlore.dev>
In-Reply-To: <140619@nixpkgs.nixlore.dev>
References: <140619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140619#issuecomment-937751471
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking at this, I am pretty confident that there is no need for sort in `mkUniqueOutPaths`. It may be an historical artefact from the older `fastUnique` (which looks similar to @xaverdh's `sortUnique` by the way). On the other hand, `formatPNames` and `hyphenPNames` *must* be sorted, but those lists are short (<70 elements). @veprbl do you agree? I suggest moving `lib.sort` inside `formatPNames`, `hyphenPNames` and run the tests.

> Can we assume that the mapping pname -> outPath is injective

No, each `pname` may have different variants (`doc`, `src`), but ~you can assume that `name` -> `outPath` is injective~. Edit: no, actually only `name + outputName` -> `outPath` is injective due to how `texlive.bin.core-big` works.

Edit 2: the tests pass if we don't sort in `mkUniqueOutPaths`. So removing the sort is sufficient to fix the CA stability issue, and it shouldn't cause a performance regression, I hope.
