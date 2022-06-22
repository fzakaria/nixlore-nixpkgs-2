From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add `attrArgName`
Date: Wed, 22 Jun 2022 13:42:08 +0000
Message-ID: <177576.c1163114344@nixpkgs.nixlore.dev>
In-Reply-To: <177576@nixpkgs.nixlore.dev>
References: <177576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177576#issuecomment-1163114344
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not terrible, not great, but not needed, so closing.

Fwiw, I also looked into making `attrsOf` pass the name explicitly, but couldn't find an easy solution.
Rough idea: types have a parameter that represents what context they expect to receive. (a crude coeffect system? Don't quote me on this)

So if `attrsOf` has now has type `type -> type`, we could make that

```
attrsOf   :: type (str -> c) -> type c
```

for all "type contexts" `c`.

A type context would be the same as, or convertible to module args.

This also enables currying; perhaps a working principled behind an alternative solution to #97378

```
x: attrsOf (attrsOf x)   :: type (str -> str -> c) -> type c
```

We can now also give descriptive types to other functions:

```
int :: type a
  # for any a

submoduleWith  :: { modules :: [module], contextualModule :: f module, ... } -> type (f module)
  # for any function f, ie not just type constructors

mkOption       :: { type :: type module, ... } -> option
  # most types are `type module` by virtue of being `forall a. type a`
  # while hardcoding `module` here is probably fine and it encodes
  # the completeness of modules nicely, we might want to support
  # something more general here, although I don't think we have any other
  # context aware types.
  # These types are for design purposes only anyway, so it doesn't really matter.
```

I would really like such semantics to back the feature and it seems quite feasible to implement it.

However, I'm dealing with plenty of more practical matters now, so I'll close it.
