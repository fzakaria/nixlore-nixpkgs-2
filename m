From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wafHook: use python3
Date: Mon, 23 Nov 2020 20:34:42 +0000
Message-ID: <104701.c732411188@nixpkgs.nixlore.dev>
In-Reply-To: <104701@nixpkgs.nixlore.dev>
References: <104701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104701#issuecomment-732411188
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is it meant to achieve

My short-term goal was to remove python2 from the `talloc` derivation, in order to go in the direction of removing all references to python2 from the closure of the nixos_minimal derivation, which is a (admittedly somewhat arbitrary) milestone we're working towards for https://r13y.com/

Currently one of the ways it still depends on python2 is via the use of `wafHook` while building `talloc`.

Now of course I could just override the wafHook specifically for `talloc`, but it seemed more healthy to make python3 the norm rather than the exception.
