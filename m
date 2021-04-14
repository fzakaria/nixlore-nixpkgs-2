From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailman-web-unstable: 2019-09-29 -> 2021-04-10
Date: Wed, 14 Apr 2021 13:05:33 +0000
Message-ID: <119135.c819502223@nixpkgs.nixlore.dev>
In-Reply-To: <119135@nixpkgs.nixlore.dev>
References: <119135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119135#issuecomment-819502223
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the actual issue with the path here? It is working just fine
> on my system, although both my core and hyperkitty are set to use
> postgres not sqlite.

Recent mailman-web has set BASE_DIR to /opt/mailman/web, so it would
look there for everything where we weren't explicitly setting the PATH,
including the SQLite database.

I think the best way forward here will be to add a way to override
BASE_DIR, and probably get that upstream.

> I would rather fix the issue than mark it as broken. The package was
> over a year out of date on nixos.

I would too, but I don't want people's working mailman instances to be
broken in the meantime, so the thing to do here was to revert and mark
broken ASAP, then start working on fixing it properly.


By the way, was there a reason you went for an update to another
unstable version when there was a release in Jan 2021 with only 8
commits since?  Was there something you needed in one of those commits?
