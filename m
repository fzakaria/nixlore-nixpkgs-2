From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.sources: docs, tests, refactoring
Date: Sat, 18 Dec 2021 10:23:08 +0000
Message-ID: <124875.c997181772@nixpkgs.nixlore.dev>
In-Reply-To: <124875@nixpkgs.nixlore.dev>
References: <124875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124875#issuecomment-997181772
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Haven't been able to confirm this yet, but it looks like this breaks a workflow in which the `src` is a nonexistent path.

Some _spacebar heating_ vibes here. How did it work and what did you use it for?

I don't think I can reproduce it using primitives in the Nix 2.4 repl, but maybe I'm overlooking something.

```console
nix-repl> builtins.filterSource (_: _: false) ./this-does-not-exist    
error (ignored): error: bad archive: input doesn't look like a Nix archive
error: getting status of '/home/user/h/nixpkgs/this-does-not-exist': No such file or directory

nix-repl> builtins.path { path = ./this-does-not-exist; filter = _: _: false; }
error (ignored): error: bad archive: input doesn't look like a Nix archive
error: getting status of '/home/user/h/nixpkgs/this-does-not-exist': No such file or directory

```
