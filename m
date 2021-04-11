From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.matplotlib: 3.3.4 -> 3.4.1
Date: Sun, 11 Apr 2021 11:42:08 +0000
Message-ID: <119008.c817293497@nixpkgs.nixlore.dev>
In-Reply-To: <119008@nixpkgs.nixlore.dev>
References: <119008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119008#issuecomment-817293497
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Those ? null only hide missing packages as they can't actually be ever null.
>
> Why can't they ever be null? If I call the expression _without_ passing that parameter, it will be null. This needs to be undone, because now, calling the expression when you do not want tk, does require you to pass in tk or at least something for tk, even though it will be unused. That's why they have `? null`.

No asserts are currently triggered in the default scope:
```
# nix-instantiate -I nixpkgs=channel:nixpkgs-unstable -E 'with import <nixpkgs> {}; python3Packages.matplotlib.override { enableGtk3 = true; enableTk = true; enableQt = true; }'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/c8cvz2ps9yxv2aifdfzqsygb3a7qvcaw-python3.8-matplotlib-3.3.4.drv
```
This would only cover a hypothetical situation where one tries to deliberately pass `null` values.

> These asserts are also not pointless. They perform an actual test. You may not like them (e.g. because of how they impact overriding) but they are not pointless.

IMO they are not just pointless, but also harmful. Remember #53487
