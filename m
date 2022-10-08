From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: "infinite recursion encountered" if config.checkMetaRecursively
Date: Sat, 08 Oct 2022 19:37:30 +0000
Message-ID: <193296.c1272384625@nixpkgs.nixlore.dev>
In-Reply-To: <193296@nixpkgs.nixlore.dev>
References: <193296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193296#issuecomment-1272384625
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that creating a custom helper function that recursively checks all `available` attributes of a derivation would be the cleanest solution. `builtins.genericClosure` is pretty efficient because the code walking the tree and checking for cycles is written in C++ (people have already build the same thing in Nix, and it was both ugly and slow). As a bonus, that solution would make the `checkMetaRecursively` option obsolete (I generally consider less options and thus less complexity as a win).

I am not convinced of your approach of simply removing the attribute from the type check, because it might clash with future attempts to tighten the type checking of `meta` (e.g. using a module system).
