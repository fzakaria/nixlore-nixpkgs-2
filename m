From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Mon, 14 Nov 2022 20:13:27 +0000
Message-ID: <200718.c1314318524@nixpkgs.nixlore.dev>
In-Reply-To: <200718@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1314318524
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is not a use case.
> 
> 
> While "joining a path" is not a use-case on its own, such an operation is needed for a lot of things. These are ones I can think of right now:
> 
> 
> 
> * Selecting a subdirectory to build, `sourceRoot`

Already supported without a relative path library.

> 
> * Getting NixOS modules, `modulesPath + "/profiles/minimal.nix"`
> 
> * Getting a specific output directory, `someDrv + "/etc/systemd/system"`

`+` works fine for these.

> Note that such a `join` operation is essentially just `+` but with normalisation.

No, because that would let you add an absolute path after a relative path, which is not a valid operation, but with the air of a legitimate operation because we have a function for it, obscuring the nastiness that's going on. You could forbid paths starting with `/` on the right hand side, but that'd probably cause more pain than it solves, especially as we're already used to `+ "/foo"`.



> > Use Nix-provided paths first and foremost.
> 
> Here's some arguments against Nix paths (should be added to the document for sure):

It's the devil we know.

> * They get imported into the store when interpolated

Useful. Where it's not desirable, you're not going to fix that with a relative path library.

>   * Notably unfiltered, which is often not what is wanted

Often not a big deal, especially since flakes filter out at least the minimum, which is the gitignored stuff. A relative path library does not fix this user error.

>   * Only makes sense for eval-time paths, so the library would be problematic for buildtime/runtime paths

Ok, show me a real world example.

>     * Poor error messages when accidentally using interpolation with buildtime/runtime paths (because they might not exist)

I don't think I've encountered these. Could you explain?

>       * Could even be a security problem with secrets being accidentally imported

Not a problem that a relative path library solves.

> * They can't be used with paths containing string context, so any path referring to derivations

Where would you use these? In IFD? Does it get complicated enough to warrant a library?

> * They normalise `/foo/bar/../baz` to `/foo/baz`, which may be wrong when `bar` is a symlink

Or it may be correct. The behavior you call correct is still very surprising, even if POSIX(?) suggests it. Most people expect to operate on file system trees, not graphs. In a tree (no symlinks), the normalisation always holds up.
  
>   * Additionally note that builtins accepting paths do resolve `..` correctly when passed strings

Relative paths would be strings, according to your proposal, so this is a reason not to implement a relative path library.

> * They normalise away trailing `/`, which is not a problem in of itself, but when doing `/some/path + "/" + "foo"`, it turns to `/some/pathfoo`, which is not right

This is unfortunate, but with a relative path library, you'll have the opposite problem that users may append a redundant slash.

Created https://github.com/NixOS/nix/issues/7301

> Here's the arguments I can think of _for_ Nix paths:
> 
> * Implement normalisation, so we don't have to (though it messes with `..`)
> * It's faster than string processing, because it's builtin

* Fewer types means fewer incompatible functions
