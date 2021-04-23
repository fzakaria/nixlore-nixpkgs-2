From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix clangd wrapper
Date: Fri, 23 Apr 2021 10:16:01 +0000
Message-ID: <120229.c825556818@nixpkgs.nixlore.dev>
In-Reply-To: <120229@nixpkgs.nixlore.dev>
References: <120229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120229#issuecomment-825556818
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The advantage here is that the compiler from the current environment is used rather what was used at compile time.
> This should even work with compilers not coming from nixpkgs...

That could probably work too.  It still (at least) carries the "one stdenv, one cc" assumption about user's project, but is otherwise more robust.

But the thing is, what we are trying to paper over in the wrapper is really a `clangd` bug -- it has full command lines in its `compile_commands.json` and should really just do the `-v /dev/null -o /dev/null` thing itself, per each compiler driver it encounters.  I don't know whether complicating the wrapper any further to get a little closer is worth it.
