From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: Optimize pipe, showWarnings and toHexString
Date: Mon, 06 Sep 2021 21:41:46 +0000
Message-ID: <135840.c913862855@nixpkgs.nixlore.dev>
In-Reply-To: <135840@nixpkgs.nixlore.dev>
References: <135840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135840#issuecomment-913862855
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with you about the goal of making Nix easier, especially for beginners. But wouldn't it be better to do this by eliminating Nix stanzas by motivating people to use clear and predictable functions which do what they are told (isn't that too imperative?) ? I would be happy if Nix had `sprintf` not just as another function to have, but with the goal of eventually replacing the dreaded `toString` with it::

```
nix-repl> toString [1 [2 3]]
"1 2 3"

nix-repl> toString 3.1e100
"31000000000000000687256513625130366543864697230582262972562799334232252318909422262412185476676976640.000000"
```

or `lib.fixedWidthString` which align to right, with no way to align to left?

Is it the library better than `sprintf`, really?

I'd remove almost whole `lib.strings.*` in favor of `sprintf`, and then the library could be be called "simple, for learning, understanding and more "
