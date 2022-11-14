From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Mon, 14 Nov 2022 19:12:17 +0000
Message-ID: <200718.c1314249265@nixpkgs.nixlore.dev>
In-Reply-To: <200718@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1314249265
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> > join [ "/foo/bar" "baz/qux" ]
> > == "/foo/bar/baz/qux"
> > ```
> 
> This is not a use case.

While "joining a path" is not a use-case on its own, such an operation is needed for a lot of things. These are ones I can think of right now:

- Selecting a subdirectory to build, `sourceRoot`
- Getting NixOS modules, `modulesPath + "/profiles/minimal.nix"`
- Getting a specific output directory, `someDrv + "/etc/systemd/system"`

Note that such a `join` operation is essentially just `+` but with normalisation.

> > ```
> > split "/foo/bar"
> > == [ "/" "foo" "bar" ]
> > ```
> 
> You're putting an absolute path in a list of path components?

This is mainly for `split` to be inversible and the split of a normalised path to be unique. We could have an `anchor` and `components` function that return `/` and `[ "foo" "bar" ]` respectively. 

> Again, this is not a use case. Why would I need this?

It's not a use case on its own no, but it's mainly there to allow people to implement their own path functions without having to use strings for that. Ideally the path library provides everything that's needed though. Can't think of a use case right now though. The design document talks about perhaps making this function internal because of that.

> > That's like your `absolutePathComponentsBetween` function.
> 
> Exactly. I didn't need a relative path library for this. Why would you make it stringly typed? That's not something we should encourage.

Even if it's represented as a list, it's still a relative path. This is definitely a use case. Note that in your source combinators PR there's a ["manual" `lib.concatStringsSep "/"`](https://github.com/NixOS/nixpkgs/pull/112083/files#diff-282a02cc3871874f16401347d8fadc90d59d7ab11f6a99eaa5173c3867e1a160R278) to undo the list representation of the relative path into a string.
