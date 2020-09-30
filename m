From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Recursive type deprecation
Date: Wed, 30 Sep 2020 00:41:52 +0000
Message-ID: <99132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99132
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Motivation for this change
In https://github.com/NixOS/nixpkgs/pull/97114 better type deprecation messages were introduced. However they didn't trigger for nested types. So for example
```nix
attrsOf string
```

wouldn't warn about `string` being deprecated, which is no good! This PR fixes this, you will get the proper warning now:

```
trace: warning: The type `types.string' of option `value' defined in `/home/infinisil/src/nixpkgs/config.nix'
  is deprecated. See https://github.com/NixOS/nixpkgs/pull/66346 for better alternative types.
```

---

To be able to get this working properly, these steps were necessary:
- The option types newly expose their subtypes directly. In addition to making this PR possible, this now also allows easy aliasing of partial options. E.g. you can use `options.foo.type.elemType` as an option type and propagate its value as an attribute of the `foo` option.
  Note: For some types, `.functor.wrapped` contains subtypes as well. This however can't be reused because that doesn't contain all the subtypes. And justifiably so, because `.functor` is only necessary for type merging.
- The type deprecation messages are issued recursively for all subtypes of a type as well. To break infinite recursion, we essentially do a breadth-first-search over the subtype graph, with type names being the node identifiers. We track the visited graph nodes with a set of type names, and don't recurse if we've already visited a node.

This does make option evaluation a bit more strict, because to be able to issue deprecation warnings, you need to evaluate all subtypes. This shouldn't be a problem in practice though. If anything, it exposes some errors. Performance will get a little worse, almost not significantly so in my testing though.

Note that https://github.com/NixOS/nixpkgs/commit/0bf115eaf6db00f26a5120e582be3c92c115b6fe doesn't really have anything to do with this PR, other than this PR being a trigger for it.

Ping @roberth @rnhmjoj @rycee @Profpatsch 

### Things done

- [x] Added tests for deprecation message functionality
- [x] Do a quick performance measurement -> Doesn't change it much.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99132
base-commit: 3ec6977d306b330e17743a6a49383ffac3c806fd
