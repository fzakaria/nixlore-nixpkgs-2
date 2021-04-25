From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] texlive: Refactors toward working texdoc
Date: Sun, 25 Apr 2021 05:42:46 +0000
Message-ID: <120578.c826261776@nixpkgs.nixlore.dev>
In-Reply-To: <120578@nixpkgs.nixlore.dev>
References: <120578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120578#issuecomment-826261776
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg-eval [results in](https://gist.github.com/GrahamcOfBorg/9bf7766bce3800da26df2a797ea5453b):

```
nix-env did not evaluate cleanly:
 ["trace: warning: Obsolete attribute `bin\' is used. It was renamed to `texliveBin\'."]
 ```

I can't find any package that using `bin`, so I presume this is from evaluating all of `texlive`'s attributes? I'm not sure what a proper fix for this is. Should `lib.warn` not be used on `bin`? (The warning was based on `lib.modules.mkRenamedOptionModule`.)
