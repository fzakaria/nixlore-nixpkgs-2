From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Fri, 28 May 2021 09:02:16 +0000
Message-ID: <123287.c850268440@nixpkgs.nixlore.dev>
In-Reply-To: <123287@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#issuecomment-850268440
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First things first: Welcome to Nix Packages! confetti_ballpartying_facepartying_face
> I will be your guide.

Thank you!

> Next thing next: please, put everything inside `stdenv.mkDerivation rec {`. This is the "nixpkgs way" of doing the things here. Indeed it is almost impossible to review your code without rewriting it first. There are many fine points I need to point you out.

Done!

With the exception of having the `name`; `gitCommit`; and the `srcs` attributes in a `let` expression. This seems to be the correct way in nixpkgs after doing some searches in the codebase.

Note the use of `gitCommit` is a temporary measure while needing to be on HEAD @ master. And in the future we'll hopefully not need the `arcan-openal` dependency (there's a fork of openal that upstream plan to use instead).

The comment marks in the attribute set that's Arcan's parameter is for (currently unwritten) documentation what the different optional dependencies enables. I haven't seen this done in nixpkgs, but I think this is a good idea.

Statically link the dependencies listed in the OP isn't strictly necessary, and is primarily done for my education. But it enables Arcan to function in more restricted environments. It's possible that I'll scrap that part when I figured out how to statically link Luajit.

**EDIT:** I would like to add that I should probably use the `makeDesktopItem` function in `durden` and `pipeworld`, but I haven't figured out yet how to do it. I've solved it (hopefully temporarily) by creating the .desktop file manually.
