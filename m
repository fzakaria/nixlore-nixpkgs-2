From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add `haskell.lib.incremental` utility
Date: Wed, 13 Sep 2023 18:33:16 +0000
Message-ID: <204020.c1718125146@nixpkgs.nixlore.dev>
In-Reply-To: <204020@nixpkgs.nixlore.dev>
References: <204020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204020#issuecomment-1718125146
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if you could hack this using IFD without needing https://github.com/NixOS/nix/pull/7362? If you have a derivation that builds a `fetchGit` expression, I believe that as long as it generates the same output, the derivation that imports it will get the same hash and so not need to be rebuilt.

-----

For example, you could do something like this:
```
 let rev = import (runCommand "hello.nix" {} ''mkdir $out;rev=$(${git}/bin/git --bare --git-dir=${./.git} log '--before={'$(${coreutils}/bin/date --iso-8601 -u)'T00:00Z}' --format=%H -n1) ; echo '"'$rev'"' > $out/default.nix'')
 in fetchGit { url = ./.; rev= rev;}
```
Now, this is absolutely horrible and very impure. It also copies the whole `.git` directory to the store every time you run it, but it seems to work (as long as you have the repo checked out in the current directory). It would probably be better to give git a url to clone from, but that would still require a semi-shallow clone (e.g. with `git clone --filter=tree:0`) each time you run it, with no way to cache the operation.

It was worse than I first thought, since I had forgotten that derivations don't have any access to git info (since that would be impure and cause needless recompilation).
