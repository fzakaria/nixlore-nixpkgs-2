From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.ifilter0: init
Date: Fri, 03 Feb 2023 18:54:13 +0000
Message-ID: <214021.c1416269607@nixpkgs.nixlore.dev>
In-Reply-To: <214021@nixpkgs.nixlore.dev>
References: <214021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214021#issuecomment-1416269607
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On PM's @balsoft also asked why not just implement this as
```nix
pred: lst: map (a: a.el) (filter ({ idx, el }: pred idx el) (genList (idx: { inherit idx; el = elemAt lst idx; }) (length lst)))
```

Arguments against this are:
- [As noticed](https://github.com/NixOS/nixpkgs/pull/119286#issuecomment-818443608) by @bb010g, The Nix implementation of `filter` _might_ blow the stack for big lists. This should really be fixed in Nix though
- It's _probably_ slower because it uses more memory, since in addition to two intermediate list allocations (same for this PR), a lot of attribute sets have to be allocated, which is not the case for this PR.

Arguably this function should be added as a `builtin` anyways though, it's very useful and can't efficiently be implemented in Nix.
