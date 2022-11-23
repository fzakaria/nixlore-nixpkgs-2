From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Wed, 23 Nov 2022 00:41:41 +0000
Message-ID: <200718.c1324407634@nixpkgs.nixlore.dev>
In-Reply-To: <200718@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1324407634
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current path problems related to `commitIdFromGitRepo` in https://github.com/NixOS/nixpkgs/pull/199772 (and its follow-ups, https://github.com/NixOS/nixpkgs/pull/201779, https://github.com/NixOS/nixpkgs/pull/202370 and some related issues) are a really good example of why a string-based path library (not doing any store imports) would be very useful.

Looking at `commitIdFromGitRepo`, these functions from the current proposal could be used:
- `join`
- `normalise`
- `isAbsolute`
- `relativeTo`

---

But I'm also just realizing that [lazy trees](https://github.com/NixOS/nix/pull/6530) in its current state essentially breaks such a string-based path library, since it makes it such that `toString` doesn't just return the string version of a path anymore:

```
nix run github:edolstra/nix/lazy-trees -- repl
Welcome to Nix 2.12.0pre20221116_561440b. Type :? for help.

nix-repl> normalPath = ./.

nix-repl> normalPath
/home/tweagysil/src/nix

nix-repl> toString normalPath
"/home/tweagysil/src/nix"

nix-repl> lazyPath = (builtins.fetchTree { type = "git"; url = ./.; }).outPath

nix-repl> lazyPath
/home/tweagysil/src/nix/

nix-repl> toString lazyPath
"/nix/store/virtual000000000000000000000001c-source"
```

This notably also breaks [the normalization function](https://github.com/NixOS/nixpkgs/pull/112083/files#diff-c7ec15b333bb1ce2cb8065610ad1952b59fbb0fa244cf272c12b7e020c2fa146R86) you're using in the source combinators PR:

```
nix-repl> toString (/. + lazyPath)
"/nix/store/virtual0000000000000000000000004-source"
```

Why is it broken? Because the lazy trees PR deprecates anything related to the `/nix/store/virtual*` paths. You can't read from it directly:

```
nix-repl> builtins.readDir (toString lazyPath)
error: cannot decode virtual path '/nix/store/virtual0000000000000000000000006-source'
```

And while you seem to be able to access a subdirectory, it's deprecated:

```
nix-repl> builtins.readDir (toString lazyPath + "/doc")
warning: applying 'toString' to path '/home/tweagysil/src/nix/doc' and then accessing it is deprecated, at «string»:1:1
{ manual = "directory"; }
```

(Oh also the error is wrong, I'm applying `toString` to `/home/tweagysil/src/nix`, not the `doc` subdirectory)

I can't see why this _should_ be deprecated though, I'll mention this in the lazy trees PR: https://github.com/NixOS/nix/pull/6530#discussion_r1029941664
