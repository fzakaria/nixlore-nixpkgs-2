From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Add declarationPositions
Date: Tue, 15 Aug 2023 02:59:42 +0000
Message-ID: <249243.c1678359314@nixpkgs.nixlore.dev>
In-Reply-To: <249243@nixpkgs.nixlore.dev>
References: <249243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249243#issuecomment-1678359314
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One somewhat annoying result of this is that it will give quite useless locations for mkRenamedOptionsModule (pointing to the definition of lib.setAttrByPath). However this is really unavoidable, since that *is* the proximate source of that attrset.

```
nix-repl> :p nixos.options.boot.binfmtMiscRegistrations.declarationsWithLocations 
[ { column = 16; file = "/home/jade/dev/nixpkgs/lib/attrsets.nix"; line = 88; } ]
```

I haven't found any other bugs. I would also consider this one a non-bug, since as far as I know, all the users here ignore such options anyway.
