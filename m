From: "dariof4" <dariof4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nyxt: 2.2.4 -> 3.1.0
Date: Sun, 04 Jun 2023 14:39:34 +0000
Message-ID: <235095.c1575594051@nixpkgs.nixlore.dev>
In-Reply-To: <235095@nixpkgs.nixlore.dev>
References: <235095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235095#issuecomment-1575594051
X-GitHub-Login: dariof4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we use submodules instead of the dependencies from quicklisp or nix packaged ones? Or, we keep two version of nyxt. One is from quicklisp, and the other is manual packaged.

Using submodules instead of quicklisp dependecies is possible, although that would cause some extra building due to not sharing Nyxt's dependecies with other lisp packages.

> Really good work, @dariof4, it is truly appreciated.
> 
> I apologise for being absent on both maintenance front and this PR, but life has been occupying.
> 
> Either ways, I've not been using Nyxt for a while now, and don't consider myself qualified enough to maintain nor review. If possible could you please also remove me from the package maintainers? (old name payas, as is present in maintainers, user id is same), TIA!
> 
> I will make sure to give the new Nyxt a spin once it reached unstable, quite excited for changes, but my current machine had quite a few troubles in the past so had to stop.

Okay, I'll remove you from the Nyxt maintainers. Thanks for your previous work maintaining it!

> Silly question: how much RAM to load both Nyxt _and_ magicl? (I know the compiler is hungry and so the question is whether it is «max» or «sum» in practice).

I'm not exactly sure how to test that since trying to build Nyxt and magicl simultaneously (`nix build .#sbclPackges.{nyxt, magicl}`) seems to always fail, I think it's because `sb-ext:save-lisp-and-die` kills the `sbcl` process, since this happens with stumpwm as well.
