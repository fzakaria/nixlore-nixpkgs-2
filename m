From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.pushDownProperties` visibility change breaks external users
Date: Thu, 18 May 2023 14:57:00 +0000
Message-ID: <231427.c1553189539@nixpkgs.nixlore.dev>
In-Reply-To: <231427@nixpkgs.nixlore.dev>
References: <231427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231427#issuecomment-1553189539
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> config = mkMerge (map generateMoreConfig config.my.option);
> ```
This has a particularly strong requirement that isn't sufficiently solved by any solution that merely derives the returned attrset structure from the values, because the number of items returned from the map can only be determined after `config.my.option` is known. Put differently, the list of top level `config` definitions must be evaluated before `config.my.option`, which is contradictory.

I'm confident that whenever the number of `mkMerge` items is variable, the module author has to specify which option trees may or may not be affected. Specifically which may, because a _may not_ solution would not scale. These restrictions seem to be fundamental for any such abstraction that is based on lazy fixpoints like the module system. (To get away from that, you'd need a more complicated iterative process that isn't just lazy evaluation / call by need, but a constraint solver or something. This does not appear feasible for the module system. This reminds me though, that it's good to read call by need in reverse; from return value to parameters, as that's the evaluation order, although order is a bit of a misnomer for such a ~chaotic~ dynamic process. But I digress.)

The need to specify which options a merge can write to has also come up in "supermodules", which is a slightly different perspective on the same kind of data flow:
 - https://github.com/NixOS/nixpkgs/pull/152785

This is similar to what you describe as

> defeat the infinite recursion by constraining the attrnames at the outer layer -- without contorting the logic everywhere below that

I think it's important for the module system to steer towards solutions that are general and robust. When it comes to robustness, one of the goals has to be the avoidance of unnecessary dependencies between options. Both "supermodules" and your solution suffer a bit from an incentive to be too general when it comes to specifying evaluation dependencies, as that's essentially what you're doing when you say
```nix
{
  assertions = mergeEachAttr.assertions;
  users = mergeEachAttr.users;
};
```
For instance, it would be more robust to specify `users.users = ` if you're not generating any groups. That way a user configuration that uses a module like yours could set your options based on `groups` information without causing an infinite recursion. Arguably this is a construed example, but it illustrates the point that deeper `mkMerge`-es are better. (when it comes to dynamic lists of definitions; `lib.mkMerge [ { users = ...; } { users = ...; } ]` would turn out fine iiuc, but `lib.mkMerge (builtins.seq config.anything [ ])` can already be a problem)

So I'm ambivalent about whether we should make this pattern easier. Fundamentally what the module system needs, to work well, is some sort of mechanical specification of which options may be written to, to the deepest point possible.
Ideally we could infer this from the function that generates the definitions, but such an analysis is not really possible; not without breaking (out of) the function abstraction like a LISP would. So instead, we need you to specify it for the module system. While we could think of alternate representations of these attribute sets, `mkTypedMerge` being one of them, I think specifying multiple `mkMerge` definitions at the deepest points is perhaps a more obvious solution.

To resolve this issue I think we should have at least one of these outcomes
 - guidance in the docs on how to specify a variable number of definitions based on an option in the same option tree (and hence the recursion leads to an implementation problem if implemented naively): specify `mkMerge` as deeply as possible
 - perhaps a new function to take care of this use case if this is more ergonomic or if this is needed in some cases not covered by deep `mkMerge`

I suppose what's annoying about multiple `mkMerge`-es is that you tend to need an extra let binding and `mapAttrs (x: x.<attrpath>)` for each of them.
Perhaps a function like `mkTypedMerge` could help out with that.
It seems that the right hand side could be generated from the attribute path. That suggest that a syntax like this could be made to work:
```nix
mkDynamicMerge
  { # deeper is better, to avoid infinite recursion
    assertions = null;
    systemd.services = null;
    users.users = null;
  }
  myList
```
... where `null` gets translated to the corresponding retrieval from all list items.

It wouldn't hurt to keep that comment around as a reminder; very few contributors would read up on mkMerge semantics.

I think `mkDynamicMerge` would be nice to specify without using the attribute path operations, but inductively instead. That way we can avoid unnecessary list allocations. For this though, I think we'd need a non-recursive version of `pushDownProperties`, as the recursion is handled by `mkDynamicMerge` instead. This is a bit speculative. Maybe using attribute path list operations is appropriate, or at least a good initial implementation.
