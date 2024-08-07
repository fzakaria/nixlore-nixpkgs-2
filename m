From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `postHook` is undocumented
Date: Wed, 07 Aug 2024 06:44:39 +0000
Message-ID: <143473.c2272738888@nixpkgs.nixlore.dev>
In-Reply-To: <143473@nixpkgs.nixlore.dev>
References: <143473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143473#issuecomment-2272738888
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had the same confusion recently. The naming is bad: `postHook` makes it sound like the hook is run at the very end of the derivation, but surprisingly, it is run at the end of `setup.sh`, so _before_ the actual build.

https://github.com/NixOS/nixpkgs/blob/3733d4b0910ff6ae09881e02b8b832ebe9998c05/pkgs/stdenv/generic/setup.sh#L1693-L1702

I guess the unfortunate naming must be due to some historical reasons. It would be better to rename it to `postSetup`, for example (and similarly, `preHook -> preSetup`).

> Conveniently, the names `preSetup` and `postSetup` are not occupied in nixpkgs, except in a couple of [wireguard](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%2FpreSetup%5Cb%2F&type=code) [configurations](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%2FpostSetup%5Cb%2F&type=code).
