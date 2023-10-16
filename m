From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.getExe': check arguments
Date: Mon, 16 Oct 2023 14:14:07 +0000
Message-ID: <260971.r1680056744@nixpkgs.nixlore.dev>
In-Reply-To: <260971@nixpkgs.nixlore.dev>
References: <260971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260971#pullrequestreview-1680056744
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> We don't really need to specify that this originates from `getExe'` as this will generate a trace anyway

I don't agree, depending on how it's run, this requires users rerunning with `--show-trace`. And it's never harmful to provide as much context as possible. And it's also what other library functions do:

```
nix-repl> lists.removePrefix [ 1 ] [ 2 3 ]
error: lib.lists.removePrefix: First argument is not a list prefix of the second argument

nix-repl> path.subpath.join [ "foo" ./bar ]     
error: lib.path.subpath.join: Element at index 1 is not a valid subpath string:
    The given value is of type path, but a string was expected
```
