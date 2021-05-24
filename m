From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Mon, 24 May 2021 08:43:51 +0000
Message-ID: <124210.c846885757@nixpkgs.nixlore.dev>
In-Reply-To: <124210@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#issuecomment-846885757
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@supersandro2000 We can't generally use `fetchpatch` with CVS-based projects (including in this case -- I checked), because of the revision headers, which are incremented every time the file is changed, which will always cause a conflict if you apply patches out of order.

We could make `fetchpatch` support this, if we made it expose `filterdiff`'s `-#`/`--hunks` option, so we could just remove the first hunk when fetching CVS patches, but nobody has done that yet.
