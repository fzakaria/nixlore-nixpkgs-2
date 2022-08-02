From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: get system type from pkgs instance
Date: Tue, 02 Aug 2022 08:07:23 +0000
Message-ID: <182983.c1202157346@nixpkgs.nixlore.dev>
In-Reply-To: <182983@nixpkgs.nixlore.dev>
References: <182983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182983#issuecomment-1202157346
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems consuming overlays is a common usecase, so perhaps an optional pkgs argument on nixosSystem would still make sense?

You can also consume overlays via [`nixpkgs.overlays`](https://search.nixos.org/options?channel=22.05&show=nixpkgs.overlays&from=0&size=50&sort=relevance&type=packages&query=nixpkgs.overlays), but `pkgs` is a better choice if you evaluate multiple machines at once.

> in a future where `nixosSystem` no longer accepts `pkgs`, the right way to pass overlays (or the evaluated `pkgs` instance itself) from the flake would be through `specialArgs`?

You could do it by adding a module. Something like this:

```
nixosSystem {
  modules = [
    ./configuration.nix
    {
      # With support for module-provided nixpkgs.overlays
      nixpkgs.pkgs = pkgs;

      # Alternative that rejects module-provided nixpkgs.overlays
      # Similar to specialArgs but not quite as absolute
      # _module.args.pkgs = lib.mkForce pkgs;
    }
  ];
}
```


`pkgs` in NixOS is more complicated than I think it should be. `specialArgs` and the above make for three significantly different ways of setting it. It's not easy to remove anything though. Probably best to document "setting pkgs" properly first.


> Or maybe somehow improving the UX for passing down args? A nixosSystem function that only takes modules and args looks really sweet.

I agree, though we should probably keep `specialArgs` because `args` is impossible to search for. Or perhaps you mean `_module.args`, but that one can't be used in `imports`.
Another idea is to add an optional `module` argument for a slightly more pleasant syntax. It does increase the number of ways we can do things though, so not sure.
