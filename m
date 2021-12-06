From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A list of packages that grep for "python2"
Date: Mon, 06 Dec 2021 20:06:50 +0000
Message-ID: <148779.c987148222@nixpkgs.nixlore.dev>
In-Reply-To: <148779@nixpkgs.nixlore.dev>
References: <148779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148779#issuecomment-987148222
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure how I feel about this issue. I think we should remove packages that use Python 2 during runtime, however in many cases (like `retroarch` and `resholve`), Python 2 is only used for build. Also in case of `retroarch` at least, it is used to build older MAME cores that will probably never be updated.
> 
> Could we target removal of all Python 2 packages instead, however keep Python 2 itself just for build purposes only? Maybe having some warn (or even an error) about usage of Python 2 in non-build contexts, for example?

I got MAME to build with Python 3 in #149114, but the issue still stands.

For example, AFAIK `resholve` uses Python 2 because Oil shell (that `resholve` uses) depends on Python 2, and depends on it explicitly: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/misc/resholve/deps.nix#L7-L8

Does it mean that `resholve` would need to bundle its own Python 2 to build?

CC @abathur .
