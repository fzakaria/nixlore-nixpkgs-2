From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: inherit allowedRequisites in mkDerivation
Date: Wed, 22 Jun 2022 19:31:30 +0000
Message-ID: <177326.c1163522178@nixpkgs.nixlore.dev>
In-Reply-To: <177326@nixpkgs.nixlore.dev>
References: <177326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177326#issuecomment-1163522178
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead, you can test this with a script like

```shell
  grep -l NIX_GIT_SSL_CAINFO $(
```

That is a really clever trick for finding fetcher-based FODs!  But I think it will only notice `fetchgit`-based fetchers.  I think you need `SSL_CERT_FILE` as well to get `fetchurl`.  And there are still some corner cases for the exotic fetchers (`fetchipfs`, etc).

> I think we can just go for it

Thanks.

> and set the strict default.

I would prefer to do that in a separate PR after this one.  That way if it causes breakage for a bunch of people the torches-and-pitchforks mob will only need to revert the change-of-default, rather than also reverting the `inherit allowedRequisites` added by this PR.  The main case I'm worried about here is PRs that have passed CI but not merged yet.  This PR merges, then those other PRs merge after it and break eval.  I think OfBorg only re-verifies eval when you push new commits to a PR.

> Going for staging doesn't really help because of the output caching.

You're right.  If this PR merges I will submit a second PR, also to master, to change the default from `null` to `[]`.  I'll also include a "don't hesitate to revert this" in the commit message for that PR.
