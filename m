From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improving NixOS support of flake
Date: Wed, 29 Jun 2022 22:33:52 +0000
Message-ID: <178837.c1170560674@nixpkgs.nixlore.dev>
In-Reply-To: <178837@nixpkgs.nixlore.dev>
References: <178837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178837#issuecomment-1170560674
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With this criterion, `config` should not be included in `specialArgs` due to its recursive nature.

Do you mean `config` the module argument? That's already provided by the module system itself.

> I think flake should not be included in sepcialArgs as well,

If you want to do `imports = [ flake.nixosModules.foo ];` in an external file, you'd have to. That's the purpose of `specialArgs` and it's the only reason why we can't specify everything in options.
We should strive to put things in options instead of `specialArgs` because they are more flexible and more unified. It's just that sometimes `specialArgs` is the only solution: for `imports`.

> The counterpart of `modulesPath` to a flake could be its `sourceInfo`,

Not sure I follow the comparison, but I agree about using `sourceInfo`. Didn't think of that.

How about a new option `system.nixos.configurationSourceInfo` to read the `rev` correctly?

> `sourceInfo` [...] It appears to be proper to include this value in `specialArgs` instead,

It's technically not wrong to do so, but this is not what `specialArgs` is for. `specialArgs` is for use in `imports`. It is also a "global" namespace that applies to the whole configuration including each and every module defined in `nixpkgs/nixos`, and each and every module you may `imports` from any flake. In this context, `sourceInfo` is an ambiguous identifier at best.

> and we can extract it right from the passed-in `self` argument.

This is good. Passing in the whole flake is a bit too much.

------

_No false conveniences_

Why not add a parameter to `nixosSystem` or its `specialArgs`?

Defining anonymous modules for the purpose of adding information from the rest of the flake is an important technique that we need to promote. If we use any indirections, we make Nix harder to learn, because the solution wouldn't carry over to other problems.

For instance you might define a reusable flake with a service module. You define `nixosModules.default = ./nixos-foo-module.nix;` because you like small files and the slightly better error messages that module files provide. Great. Your module defines a system service that runs the `default` package in the flake. But how do you reference that? Your module will be loaded into some other flake's `nixosSystem` invocation, and you don't want to (and shouldn't) ask a client flake author to set any `specialArgs`, because they expect to have a default setting for the package, and configurability is already provided by the NixOS module itself. Well, the solution is the same as for `sourceInfo`: pass it in by anonymous module.

```nix
    nixosModules.default = {
      imports = [
        ./nixos-foo-module.nix
        ({ lib, ... }: { 
          service.foo.package = lib.mkDefault self.packages.${pkgs.stdenv.hostPlatform.system}.default;
        })
      ];
    };
```

vs

```nix
    nixosConfiguration = lib.nixosSystem {
      modules = [
        ./configuration.nix
        system.configurationSourceInfo = self.sourceInfo;
      ];
    };
```

These can be understood to be the same thing, basically the same solution to the same problem. By doing something custom, we lose that, making the learning curve longer and taller for an absolutely tiny gain early on.
