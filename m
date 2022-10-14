From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.python3 has no builtin modules
Date: Fri, 14 Oct 2022 21:14:15 +0000
Message-ID: <138448.c1279474735@nixpkgs.nixlore.dev>
In-Reply-To: <138448@nixpkgs.nixlore.dev>
References: <138448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138448#issuecomment-1279474735
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure that's a great solution, there are so many packages that depend on python that we'd have a huge amount of closure bloat if each one of these needs its own bespoke recompiled python with integrated libraries.

I think python is so tied to the concept of dynamically loading modules, that it wouldn't be surprising to have a python interpreter which is still loading dynamic modules in an otherwise static distribution. We'd still ensure that the python interpreter itself and its builtins are statically compiled, anyway.
