From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Mon, 14 Nov 2022 22:22:34 +0000
Message-ID: <200718.c1314488827@nixpkgs.nixlore.dev>
In-Reply-To: <200718@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1314488827
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @roberth Please note that my arguments in [this comment](https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1314278648) are not related to the discussion of supporting relative paths. This is about a path library in general, irrespective of whether relative paths are supported in any way. I'm not replying to all your arguments where that's the counter.

Yeah, we're discussing multiple things at once. Maybe I was too focused on relative paths.

> Yes I simplified it.. The `join` described in the design document always adds a `/` between and only allows the first argument to be an absolute path. We should err on the side of caution.

That seems like a sensible function then.

> > Often not a big deal, especially since flakes filter out at least the minimum, which is the gitignored stuff.
> 
> Nix can't assume Flakes is used, but yes they do make this a bit better.

True. I don't think there's much we can do on the library side to improve this unless we reject Nix paths altogether, turn them into a library implementation detail and forbid path expressions in user code. This seems excessive.

> > > * Poor error messages when accidentally using interpolation with buildtime/runtime paths (because they might not exist)
> > 
> > 
> > I don't think I've encountered these. Could you explain?
> 
> ```
> nix-repl> "${/var/lib/someService}"
> error: getting status of '/var/lib/someService': No such file or directory
> ```

Seems fixable: https://github.com/NixOS/nix/issues/7303

> This would happen if a path is accidentally interpolated when not meant to
> 
> > > * They can't be used with paths containing string context, so any path referring to derivations
> > 
> > 
> > Where would you use these? In IFD? Does it get complicated enough to warrant a library?
> 
> No just a simple `join [ pkgs.hello "bin/hello" ]`, wouldn't work if this was converted to a Nix path.

Build outputs can not be converted to path values. This would tend to cause IFD for no good reason.

> This is a generic path library, it shouldn't be limited to just "eval-time paths you're intending to import"

I'm ok with a path join function, but I am not convinced that we need an extensive path library.

> > > * They normalise `/foo/bar/../baz` to `/foo/baz`, which may be wrong when `bar` is a symlink
> > 
> > 
> > Or it may be correct. The behavior you call correct is still very surprising, even if POSIX(?) suggests it. Most people expect to operate on file system trees, not graphs. In a tree (no symlinks), the normalisation always holds up.
> 
> Or it may be correct, but the Nix path type has no business assuming it doesn't matter. Yes, `realpath` supports two modes, `--logical` (that's what Nix does), or `--physical` (the default). Strong disagree that `--logical` is what people expect. If anything it should be `--physical` because it's the default. But in any case, it's really not up for the Nix path type to determine that. The code reading from that path should determine that.

So symlinks are a leaky abstraction. This is more reason to avoid over-abstraction in the form of a path library.

> > * Fewer types means fewer incompatible functions
> 
> Such as?

This is a general observation. If your (total) functions support one type, all functions can be combined arbitrarily. This is useful. Often this is not quite achievable, but an approximation of this ideal is already pleasant to work with. This is the "algebraic" or "combinator" flavor of libraries. On the other end of the spectrum, you have libraries with many types, and few functions that operate on each particular type. For a library that is about a "single" type, paths, the latter would be a disaster.

A concrete example would be `src` in `stdenv.mkDerivation`. It supports strings with context, or paths. If we add a third type of path, support would have to be added for this new type of path. If it's a representation of relative paths, it is not even possible to reasonably implement it, because it doesn't contain enough information. In other cases, support for a new type of path may simple not have been added yet, and the extra code complexity imposed by matching the expectations around the new path type is far from ideal. It's also possible for such functions to consume the new path type in a wrong or inconsistent way that does not match other interpretations of the new path type.
