From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Add `enumAttrs` and `enumWith`
Date: Sun, 13 Aug 2023 11:57:31 +0000
Message-ID: <246939.c1676336605@nixpkgs.nixlore.dev>
In-Reply-To: <246939@nixpkgs.nixlore.dev>
References: <246939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246939#issuecomment-1676336605
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > That said, the type should come with a caveat that the original definition is lost and can not be recovered in a later change without changing the module interface in a possibly breaking manner.

In fact, there is a way to preserve an original value (argument passed to `enum*` function), by overriding `typeMerge` and `functor` attributes of a generated type.

```nix
enum = values:
  enumWith (map (v: keyValuePair v v) values)
  // rec {
    typeMerge = defaultTypeMerge functor;
    functor = (defaultFunctor "enum") // { type = enum; payload = values; binOp = concat; };
  };
```

Though this would block merging otherwise affine types, e.g. `enumAttrs` and `enumWith`. And I can't find a `functor` extraction used anywhere in nixpkgs, especially given that `functor` attribute is described as "internal" in `mkOption`.
