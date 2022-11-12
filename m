From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Sat, 12 Nov 2022 10:48:13 +0000
Message-ID: <200718.c1312452216@nixpkgs.nixlore.dev>
In-Reply-To: <200718@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1312452216
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil 

> @roberth Relative paths are needed on a very basic level of just appending path components, e.g.
> 
> ```
> join [ "/foo/bar" "baz/qux" ]
> == "/foo/bar/baz/qux"
> ```

This is not a use case.

> should work, the second element is a relative path. And the opposite:
> 
> ```
> split "/foo/bar"
> == [ "/" "foo" "bar" ]
> ```

You're putting an absolute path in a list of path components?

Again, this is not a use case. Why would I need this?

> outputs relative paths. Another case is for your source combinators, where you want to pass a subpath via e.g. `./foo/bar`, which then gets converted to an absolute path by Nix. To get back the relative path you need to
> 
> ```
> relativeTo ./. ./foo/bar
> == "foo/bar"
> ```
> 
> That's like your `absolutePathComponentsBetween` function.

Exactly. I didn't need a relative path library for this. Why would you make it stringly typed? That's not something we should encourage.

> Regarding `..`, I'm not yet sure whether that should be supported at all (should it throw an error or be ignored?). See the document for arguments for/against it. The safer default would be to throw an error at least for now.

If we throw it out, path components are all we need, and those are just lists of strings.

Please, please, show me a use case where *users* need a relative path library. Relative paths are a mess, with tons of corner cases and silly representations. You've shown that very clearly in the design document. By engaging with bad data types or representations, you'll only make code more confusing and error prone.

If everyone jumps off a cliff, that's not a reason for us to jump off a cliff.
