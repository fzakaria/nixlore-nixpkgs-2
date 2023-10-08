From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Sun, 08 Oct 2023 23:44:27 +0000
Message-ID: <256324.c1752194743@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1752194743
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so should `final` only be used for `callPackage`?

Nah, `final` should be the default. Only use `prev` when you need to access the same attribute that you're assigning, e.g.

```nix
final: prev: {
  # Both assigning and accessing `foo` -> use `prev`
  foo = prev.foo.override {
    # Not assigning anything for the overlay -> use `final`
    bar = final.bar_2;
  };
  
  # Assigning `baz` but accessing `baz_2` -> use `final`
  baz = final.baz_2;
}
```

The last change looks like the right direction to me, and indeed I see you don't even need the `prev` argument in `cuddn` anymore, which makes sense given the above rule :)

In fact if in all the internal overlays you never need `_prev`, you could avoid using overlays altogether. If you don't need `prev`, overlays are just a complicated way of doing `//`. Though `prev` gets useful at least as soon as you have a nested scope where different components should add different attributes.
