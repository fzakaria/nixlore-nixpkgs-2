From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset`: Representation for empty file sets without a base path
Date: Tue, 26 Sep 2023 01:34:36 +0000
Message-ID: <257351.c1734695922@nixpkgs.nixlore.dev>
In-Reply-To: <257351@nixpkgs.nixlore.dev>
References: <257351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257351#issuecomment-1734695922
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the base path of `intersect ./foo ./.` should instead be `./foo`.

Agreed that the combination of `intersect ./foo ./.` and `toSource { root = ./foo; }` as you describe it may be confusing, but not convinced about  `intersect` in isolation. Just from looking at it, it's not evident what the base path *should* be, and intuitively I'd say it's their common prefix. If you want it to be the longest path in the resulting set, it should be documented very visibly. Maybe even guard it by an invariant that the base path is never shortened in operations?

Only then it seems inevitable to produce a special kind of value for `intersect ./foo ./bar`.

@roberth: Fully agreed. A particularly involved implementation is still better with a well-articulated rationale.
