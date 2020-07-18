From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sile: 0.10.4 -> 0.10.9
Date: Sat, 18 Jul 2020 09:47:12 +0000
Message-ID: <92152.c660457954@nixpkgs.nixlore.dev>
In-Reply-To: <92152@nixpkgs.nixlore.dev>
References: <92152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92152#issuecomment-660457954
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar I invited you as a collaborator to my fork of this repository

Thanks. I'll PR you there once I'll get something working.

> Again, this is a catch 22 and a big deal for many software projects. Limiting yourself to git snapshots is not a good plan. You can work around this for SILE, but it's not the right solution.

We are not limited to pure git snapshots of course. Almost all standard GNU packages we ship are built from the releases that include a premade `./configure` script. We also have hooks that enable building autoconf based projects by running either `./bootstrap.sh` & friends. However, I tried pretty hard to use these scripts and to build sile straight from git, but it didn't work out. Hence I'd conclude it's not worth the effort. FYI, @r-ryantm also updates packages based on information from repology - meaning that it might be possible for you to only worry about updating sile for your distro alone, and it will then pick up the update based on information from there.

> @doronbehar I botched the automake install rules as they apply to the Docker image we build. The issue doesn't apply to the Nix build at all (it's a race condition while bundling all the Lua dependencies) but I'm going to be tagging yet another patch release, v0.10.8, to fix it soon.

Great. I tried building 0.10.7 with automake 1.15 and interestingly it failed with:

```
WARNING: 'automake-1.15' is probably too old.
         You should only need it if you modified 'Makefile.am' or
         'configure.ac' or m4 files included by 'configure.ac'.
         The 'automake' program is part of the GNU Automake package:
```

Ideally, release tarball should not need automake & autoconf at all, but it's not big deal that you do. Feel free to decide what ever you want for 0.10.8 and to ping me to test it.
