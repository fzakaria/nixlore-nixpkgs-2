From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Sat, 23 Apr 2022 10:08:09 +0000
Message-ID: <155851.c1107446186@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1107446186
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still thinking about this BTW.

There is a performance problem with `cl-generic` and `cl-ana` - they have big dependency trees, and Nix evaluator is taking a long to eval it. Maybe it's not caching already evaled nodes?

Also added some [CI](https://github.com/Uthar/nix-cl/actions/workflows/build-packages.yml) to test building with different CL implementations. Currently I'm aiming to build what's in `pkgs.lispPackages` because running the whole Quicklisp would be better done on a faster machine.

Trying to figure out how to put the packages into SQLite instead of making a huge nix file. This way different backends (Quicklisp, Ultralisp, cl2nix etc.) can be combined more easily. Nix can consume such a database with `builtins.fromJSON` + `sqlite3 -json pkgs.db "select ..."`. 

There are some advantages of doing it this way: 

- It's language agnostic (or more like SQL as a common ground, most languages have SQL generator libraries already). 

- There is the possibility of manually adding packages (maybe through a web form), which would be safer/easier out of the box because of ACID. So no need to write a lot of validation code. Kind of weird idea but I like it. Probably it would take some time to come up with a good schema for this.

And I was thinking, with flakes the direction is more towards decentralized/independent... well... flakes... instead of putting everything in the nixpkgs monorepo. So is there a point in putting new code in `nixpkgs#legacyPackages`?
