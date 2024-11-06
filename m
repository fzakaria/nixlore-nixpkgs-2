From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: option to determine SOURCE_DATE_EPOCH in fetchers
Date: Wed, 06 Nov 2024 09:17:05 +0000
Message-ID: <256270.c2459088586@nixpkgs.nixlore.dev>
In-Reply-To: <256270@nixpkgs.nixlore.dev>
References: <256270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256270#issuecomment-2459088586
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks great. Is there any problem other than merge conflicts to prevent it from becoming an open PR?

Thanks! As mentioned in the issue text and the comments, this change still needs tests.

Also, some people mentioned that a possible downside of this change is that it means fetching the same source from different places (e.g. from a tarball or from version control) now would produce a different output/hash. I suspect this "par for the course" because this is *already* the case in the majority of situations, especially when passing non-default options to various fetchers - but it might be good to double-check that is indeed the case.
