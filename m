From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Mon, 14 Nov 2022 23:20:59 +0000
Message-ID: <200718.c1314537543@nixpkgs.nixlore.dev>
In-Reply-To: <200718@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1314537543
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build outputs can not be converted to path values. This would tend to cause IFD for no good reason.

There's no problem with `join [ hello "bin/hello" ]` if a string is returned. And there's no reason why that would cause IFD, path operations don't cause IFD. Only calling builtins that read from the filesystem can cause IFD, irrespective of whether you pass them Nix paths or strings.

> I'm ok with a path join function, but I am not convinced that we need an extensive path library.

This proposal is actually kept fairly minimal imo, which functions do you think are unnecessary?

> So symlinks are a leaky abstraction. This is more reason to avoid over-abstraction in the form of a path library.

Perhaps symlinks are leaky, but people are still using them and [expect them to work in a certain way](https://github.com/NixOS/nix/issues/2109). There's no abstraction introduced by this current proposal, it's really just the same absolute and relative paths strings used all throughout Linux, so not sure what you mean by over-abstracted.

> A concrete example would be `src` in `stdenv.mkDerivation`. It supports strings with context, or paths. If we add a third type of path, support would have to be added for this new type of path. If it's a representation of relative paths, it is not even possible to reasonably implement it, because it doesn't contain enough information. In other cases, support for a new type of path may simple not have been added yet, and the extra code complexity imposed by matching the expectations around the new path type is far from ideal. It's also possible for such functions to consume the new path type in a wrong or inconsistent way that does not match other interpretations of the new path type.

That is an argument. Specifically something like `mkDerivation { src = join [ ./. "src" ]; }` wouldn't work, which is unexpected if you don't know that `join` returns a string that isn't imported into the store. A mild counter-argument is that in most cases you don't want to import a directory unfiltered and without a constant store path name. If you use `lib.sources.*` this all isn't a problem since it explicitly imports the path into the store using `builtins.path`.

This does give me an idea though: How about making it such that this path library returns the same data type as it gets as an input. So
- `join [ ./. "src" ] == ./src`
- `join [ "/var/lib" "someService" ] == "/var/lib/someService"`

Then `src = join [ ./. "src" ]` would work again without extra effort and as expected. Similarly `src = join [ "/var/lib" "someService" ]` wouldn't work as expected (you're just passing a string, just like `src = "/var/lib/someService"`).
