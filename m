From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Mon, 14 Nov 2022 21:05:20 +0000
Message-ID: <200718.c1314377529@nixpkgs.nixlore.dev>
In-Reply-To: <200718@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1314377529
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Please note that my arguments in [this comment](https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1314278648) are not related to the discussion of supporting relative paths. This is about a path library in general, irrespective of whether relative paths are supported in any way. I'm not replying to all your arguments where that's the counter.

> > Note that such a `join` operation is essentially just `+` but with normalisation.
> 
> No, because that would let you add an absolute path after a relative path, which is not a valid operation, but with the air of a legitimate operation because we have a function for it, obscuring the nastiness that's going on. You could forbid paths starting with `/` on the right hand side, but that'd probably cause more pain than it solves, especially as we're already used to `+ "/foo"`.

Yes I simplified it.. The `join` described in the design document always adds a `/` between and only allows the first argument to be an absolute path. We should err on the side of caution.

> Often not a big deal, especially since flakes filter out at least the minimum, which is the gitignored stuff.

Nix can't assume Flakes is used, but yes they do make this a bit better.

> 
> > * Poor error messages when accidentally using interpolation with buildtime/runtime paths (because they might not exist)
>
> I don't think I've encountered these. Could you explain?

```
nix-repl> "${/var/lib/someService}"
error: getting status of '/var/lib/someService': No such file or directory
```

This would happen if a path is accidentally interpolated when not meant to

> > * They can't be used with paths containing string context, so any path referring to derivations
> 
> Where would you use these? In IFD? Does it get complicated enough to warrant a library?

No just a simple `join [ pkgs.hello "bin/hello" ]`, wouldn't work if this was converted to a Nix path. This is a generic path library, it shouldn't be limited to just "eval-time paths you're intending to import"

> > * They normalise `/foo/bar/../baz` to `/foo/baz`, which may be wrong when `bar` is a symlink
> 
> Or it may be correct. The behavior you call correct is still very surprising, even if POSIX(?) suggests it. Most people expect to operate on file system trees, not graphs. In a tree (no symlinks), the normalisation always holds up.

Or it may be correct, but the Nix path type has no business assuming it doesn't matter. Yes, `realpath` supports two modes, `--logical` (that's what Nix does), or `--physical` (the default). Strong disagree that `--logical` is what people expect. If anything it should be `--physical` because it's the default. But in any case, it's really not up for the Nix path type to determine that. The code reading from that path should determine that.

> * Fewer types means fewer incompatible functions

Such as?
