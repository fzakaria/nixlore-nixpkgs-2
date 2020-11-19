From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conftest: return to less ldflags
Date: Thu, 19 Nov 2020 18:39:47 +0000
Message-ID: <104293.c730562956@nixpkgs.nixlore.dev>
In-Reply-To: <104293@nixpkgs.nixlore.dev>
References: <104293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104293#issuecomment-730562956
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-s` is an ld flag to strip but the patch phase (or maybe a different phase) does that anyway. `-w` is a flag I've seen a lot but I wasn't super knowledgable about.
Apparently the ldflag `-s` can strip a bit more thoroughly than `strip` so I guess it could be left in. `-w` apparently removes "DWARF generation" which would save a small amount too.

I'm mainly removing them because I was asked to document them but if they're not worth having may as well drop them

I guess they could stay in...
I'll try compare the two sizes with and without

---
Edit:

with `-s -w`: `29.4 MB`
without: `34.7 MB`

I guess `5.3 MB` or a `15.3%` size reduction is nothing to stick your nose up at.

Extra testing:
with just `-s`: `29.4 MB`
just `-w`: `34.7 MB`

Seems like `-s` is the one doing the heavy lifting
