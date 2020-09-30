From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlay/overriding improvement plan
Date: Wed, 30 Sep 2020 20:40:34 +0000
Message-ID: <99100.c701632856@nixpkgs.nixlore.dev>
In-Reply-To: <99100@nixpkgs.nixlore.dev>
References: <99100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99100#issuecomment-701632856
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyways, I should start explaining how I think this can be solved:

One of the main insights I had while thinking about this was that currently the **override author** is responsible for getting overrides correct. This is just how it is for how overlays currently work, you need to know how to modify the original `super` to include what you need.

However it doesn't have to be this way: By redesigning overlays slightly, we can shift this responsibility to the **package set author**. This means that whoever defines the package set will be specifying in Nix code how it should be overridden, such that the people that actually write overrides won't have to know about it.

---

How can this be implemented though? You see, currently overlays are just applied by essentially using `super // overlay`. This means that any attributes in `super` are just overridden completely. However `super` actually contains the original package set definition, the one specified by the package set author. If we want to allow them to control how overrides are applied, we need to allow them to specify how the `//` operation should work for their attribute!

So what we do is to change the `//` for overlays to instead do something like this:
```nix
left: right:
  left // builtins.mapAttrs (name: rval:
    # If the left attribute defines a custom merging strategy
    if left ? ${name}.overlayMerge
    # use that to merge the two values together
    then left.${name}.overlayMerge left.${name} rval
    # Otherwise override completely (old behavior)
    else rval
  ) right
```
Now with this, you can have an initial overlay that defines a package set:
```nix
self: super: {
  set = {
    foo = 10;
    # Multiple definitions of this set should be merged together
    overlayMerge = lval: rval: lval // rval;
  };
}
```
And another one that extends this set how you'd expect it:
```nix
self: super: {
  # Just like that!
  set.bar = 20;
}
```
Which with this new merging strategy will **not** give you `{ bar = 20; }` like before but
```nix
{
  bar = 20;
  foo = 10;
  overlayMerge = <LAMBDA>;
}
```
instead! So just by changing the `//` for overlays, we're able to have a much better user interface. Previously to achieve the same you'd have to do
```nix
self: super: {
  set = super.set // {
    bar = 20;
  };
}
```
---

Now this is just a single insight I had. This allows us to solve the problem of overlays being very hard to get right, given that the package set author provides a good enough `overrideMerge` function. However there are still problems with this, which I'll get to in future comments.
