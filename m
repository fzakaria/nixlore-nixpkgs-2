From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell builds do not always build/source test dependencies
Date: Fri, 20 Nov 2020 07:24:46 +0000
Message-ID: <104349.c730958996@nixpkgs.nixlore.dev>
In-Reply-To: <104349@nixpkgs.nixlore.dev>
References: <104349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104349#issuecomment-730958996
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@expipiplus1 Thanks for the suggestion with the order of overriding `args`.  That turned out to make the difference.  I agree this is pretty tricky.

> Why isn't `doBenchmark` always turned on like I suggest `doCheck` is above, would it make any difference to always enable it?

This is a good question.

I think it depends on how we want `shellFor` to be used.  If we want `shellFor` to be able to explicitly ignore deps for benchmarks and tests, then we really need `shellFor` to have the option to disable/enable `doBenchmark` and `doCheck`.

If we want `shellFor` to be dumb and just take all the transitive deps of its packages, then we could just always set `doCheck` and `doBenchmark` to `true`.  But in this case, the user would always have to do something like this `mkDerivation` override to control  whether tests and benchmarks are enabled for all the packages in the Haskell package set.

I don't think there is a "correct" answer here, we just need to think about what would be easier for the most end-users.
