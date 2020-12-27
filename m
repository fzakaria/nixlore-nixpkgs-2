From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs is a mess
Date: Sun, 27 Dec 2020 20:10:46 +0000
Message-ID: <107539.c751510758@nixpkgs.nixlore.dev>
In-Reply-To: <107539@nixpkgs.nixlore.dev>
References: <107539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107539#issuecomment-751510758
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> when you are doing a thing that will eventually fail (unfree/wrong platform will not go away)
>The problem isn't *that* it's doing that, it's *how*. It's a dumb abort as soon as you try to touch it.
>
>Packages that aren't available for your platform, are unfree, broken or have some other well-defined defect don't behave like that.

We still have some packages that behave like that (at least in generated package sets where for some packages some combination doesn't make sense).

I think as long as we have those it is fine for the fail-early attribute to do the immediate abort; if it ends up the only evaluation error in a typical Hydra evaluation, I agree it should be converted to fail like a broken package (maybe combining all the possible types of failure).

>> A simple well-defined exception of darwin?
>
>I think you're misunderstanding me, I don't want everything under pkgs to be a derivation that can be instantiated or even built, I want to get pkgs into a state where I can work with its attributes without `abort`ing unexpectedly (or worse).
>
>Quote:
>
>>> Everything under pkgs should at least eval so far to be type-checkable. 
>
>Something simple like `filterAttrs (n: v: !v.meta.broken) pkgs` should be possible in a well-behaved set of pkgs IMO.

Arguably, filtering for being a function and filtering or recursion for being a sub-package-set would be also allowed…

>> Note that a ton of such wrappers need to be maintained together with some package
>Why would that be an issue?

Well, making change in two places is easier than in three and all that.

>What I can think of on the top of my head:
>
>* constants: just values (e.g. lib.trivial.release)
>* pkgs: constants that can be instantiated to a single drv when not defect and have some metadata (pname, version, meta)
>* functions: lambdas with a name
>* generators: functions that eval to a pkg (or set of pkgs?) given some arguments (e.g. pkgs.runCommand, fetchers)
>* wrappers: generators that take a pkg and return a new pkg that extends the old one
>* sets of all the above

Here functions overlap with generators and wrappers overlap half with generators and half with pkgs, right?

>What else is there?
>
>After we've done that we think about how to integrate them into nixpkgs data structure, move around all the things that are in the wrong place and then throw them together to get back a superset of the current pkgs.
