From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: throw vs assert in packages
Date: Sun, 16 Jan 2022 21:03:26 +0000
Message-ID: <154292.c1013951871@nixpkgs.nixlore.dev>
In-Reply-To: <154292@nixpkgs.nixlore.dev>
References: <154292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154292#issuecomment-1013951871
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, using `||` here is a cute trick, can we package that up into a function? Maybe even change `assertMsg` to use that?

So that would be something like

```nix
cond: msg: x: assert cond || throw msg; x
```
or
```nix
cond: msg: assert cond || throw msg; x: x
```

These are subtly different and I believe that the latter is better because it the prior will not fire until the last application, which may not occur.

The latter is behaviorally indistinguishable from `throwIfNot`.

Again, the `assert` keyword is useless when it occurs in helper functions like these.

I guess you could currently use its syntax at the call sites instead, you please, but it is semantically questionable and, like any hack, may complicate the evolution of the evaluator if, assuming `nix` devs take `nixpkgs` into account (they should).

```nix
# I wouldn't recommend this, but I think this is what you're proposing:
assert throwIfNot foo "my nice error message";
# …
```

I wouldn't rename `throwIfNot` to `assertMsg`, because the function itself has nothing to do with `assert`, making it a confusing name.
