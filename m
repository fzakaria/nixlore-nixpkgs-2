From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module system: detect and report erroneous diamond dependency
Date: Fri, 27 Sep 2024 08:32:44 +0000
Message-ID: <215496.c2378745043@nixpkgs.nixlore.dev>
In-Reply-To: <215496@nixpkgs.nixlore.dev>
References: <215496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215496#issuecomment-2378745043
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The downside of adding a key is that it could erroneously deduplicate modules that are actually distinct, leading to only one of them taking effect, silently ignore the other(s). (ie the problem at the start of the issue description)

So it's a tradeoff where we have to try and pick the lesser evil on a case by case basis until we have a mechanism by which this conflict can be detected.

> * Should all "anonymous modules" explicitly declare a key?

No, anonymous modules that are only part of the `imports` of a named or keyed module don't need a key if they are "inline" and not in a let binding somewhere. For example:
```nix
# file.nix
{ someFlake }: {
  imports = [
    # These don't need keys
    (mkRemovedModuleOption <...>)
    ({ ... }: { foo = true; })
    
    # These do
    someFlake.modules.foo.bar
  ];
}
```
> * [this sample repo](https://github.com/jfly/nixos-modules-diamond-dependency/tree/main)?

`import` anonymizes; it consumes the path and doesn't give it back. Never use it on a module, unless you want to apply a module's effect twice, which would be strange. Just never use it. It's bad for deduplication and bad for error message quality.

`importApply` does not degrade error message quality, but still does not deduplicate:
```nix
# flake.nix outputs, bad
nixosModules.foo = {
  imports = [
    # This might actually work if foo.nix only has mergeable things in it
    # It'd be best to turn foo.nix into a function that's in an attribute, and name it like mkRemovedOptionModule etc.
    (importApply ./foo.nix { inherit self; })
    (importApply ./foo.nix { self = inputs.nixpkgs; })
  ];
}
```
------

For flakes in particular, I would recommend to always set the file and key generically.
If you use flake-parts, [this module](https://flake.parts/options/flake-parts-modules) sets a file and key for you.

> * Is this documented anywhere?

TBD. The reference documentation is already incomplete, and this is an emergent behavior, so yeah. But this needs to be documented :+1:
I think what needs to be done is that the module system gets documented with the same tooling as the rest of `lib`. That way at least the `importApply` docs are more visible.
```
$ nix run nix/2.24.8 repl nixpkgs
nix-repl> :doc lib.modules.importApply
Function importApply
[...]
```
This would at least give a hint, but a section about deduplication or perhaps even best practices would be in order.
