From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: reusable assertions
Date: Tue, 20 Jun 2023 11:05:39 +0000
Message-ID: <207187.c1598571934@nixpkgs.nixlore.dev>
In-Reply-To: <207187@nixpkgs.nixlore.dev>
References: <207187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207187#issuecomment-1598571934
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think those belong under `_module` as well.

Removing them from `config` means that we'll have no way (as of yet) to retrieve them for independent evaluation.
Making the checks independent is crucial for avoiding infinite recursions, so without adding a new "out of band" data flow, laziness is in direct conflict with moving them into `_module`.

As for the reason why, here's a simple example, 
```
settings: submodule, maybe with a freeformType
settings.foo: int
settings.bar: int
settings._module.assertions.foo_is_even: bool
```

Now a user defines
```nix
{ config, ... }: {
  settings.foo = config.settings.bar * 2;
}
```

So now `foo` depends on `settings.bar`, which depends on `settings`, which depends on the side effects of that submodule, which depend on `foo`, and that's an infinite recursion.

While you could argue that this situation is avoidable in one way or another, the problem is that the situation will occur, and infinite recursions are very hard to work with for users.

So if you want to have it in `_module`, you need to at least add a way to retrieve the checks outside of `config`, which means change the types `submodule`, `attrsOf` and `listOf` to pass `_module` around, or at least an attribute within it, and then change the `options` module argument to expose this to the modules.
