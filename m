From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Add mkPostMerge
Date: Mon, 14 Feb 2022 21:41:10 +0000
Message-ID: <157070.c1039595342@nixpkgs.nixlore.dev>
In-Reply-To: <157070@nixpkgs.nixlore.dev>
References: <157070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157070#issuecomment-1039595342
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've argued for this before, but I think this problem is best solved by deprecating `types.listOf` and others like it. We'd replace them with better alternatives. E.g. instead of `types.listOf types.str` it would be `types.attrsOf types.bool`. We could also have a `types.stringSet`, which would work the same way but also automatically transform `[ "foo" "bar" ]` into `{ foo = true; bar = true; }` for convenienc. This removes two problems in one go:
- Makes module order not influence definitions anymore
- Allows people to remove definitions with `{ foo = false; }`
