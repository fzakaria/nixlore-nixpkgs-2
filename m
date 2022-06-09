From: "RasmusRendal" <RasmusRendal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Build cmake packages directly from nix store
Date: Thu, 09 Jun 2022 16:22:50 +0000
Message-ID: <177036.c1151343321@nixpkgs.nixlore.dev>
In-Reply-To: <177036@nixpkgs.nixlore.dev>
References: <177036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177036#issuecomment-1151343321
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ah, makes sense. How about only setting cmakeDir=$src if $src is defined?

> src will be defined, it will just be a tarball in the Nix store.

So we check whether `src` is a directory or a file?

> > `rg -l '[iI]nputs = .* cmake '`

> These days, we do not put all inputs on the same line so this will not find many expressions.

> Also more commonly when you have a failure, it is in a stuff that CMake produced, so you will still have /build paths in majority of cases.

Okay, just searching `cmake` gives 540, out of 8953 that mention `cmake`. However, I still think patching the old files will be easy, since it should just be a matter of adding `cmakeDir = "./$oldValue"`.

> This sounds more like it should be an option that can be enabled during development and should be disabled whenever you're done. I also don't think 'normal users' necessarily like to have sources for all their packages shipped together with the packages if not needed.

Good point. Whether the sources will actually end up included does depend on some of the Nix semantics I'm not entirely sure about, specifically about how dependencies are calculated. Does Nix act as a conservative garbage collector, or do you have to be more explicit about your dependencies?

Normally, with gcc at least, there should be no references to the paths of your sources, unless you are adding them explicitly, or you are building in debug mode. Since we're talking about end users, the second case won't be a problem, but there might be some problems if:
- Nix acts as a conservative garbage collector, and all paths in the result of a derivation are assumed to be dependencies of the derivation, even in binary files
- The given binary leaks information about where it was built, even in release mode

I would really appreciate some input from someone more familiar with the NIx semantics on the first point, in regards to whether nix acts as a conservative garbage collector.
