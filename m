From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce `types.raw`
Date: Thu, 17 Feb 2022 18:46:51 +0000
Message-ID: <160489.c1043295380@nixpkgs.nixlore.dev>
In-Reply-To: <160489@nixpkgs.nixlore.dev>
References: <160489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160489#issuecomment-1043295380
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth This type still works with `mkForce`, `mkIf` and co., just not deeply. E.g. this works and gives a result of `30`:

```nix
let lib = import ./lib; in

lib.evalModules {
  modules = [
    {
      options.foo = lib.mkOption {
        type = lib.types.raw;
      };

      config.foo = lib.mkMerge [
        (lib.mkIf false 10)
        20
        (lib.mkIf true (lib.mkForce 30))
      ];
    }
  ];
}
```

`types.anything` is similar to `types.raw` in that it accepts any value, however `types.anything` recurses deeply into the structure to apply any `mkForce` and co. And that is what makes `types.anything` very unsuitable for below-described use cases.

The main use case for `types.raw` is values that aren't meant for the module system to be evaluated and merged, because they come from outside the module system. So e.g. things like package sets, which have their own merging strategies incompatible with the module system: overlays, overrides, extends, etc. The module system also shouldn't try to inspect these values for any `mkForce`s and co, which would make it excessively strict in evaluation without any benefit, since you won't be using `mkForce` and co. for e.g. `pkgs.hello`

Other than `_module.args` I can also think of `nixpkgs.pkgs` and options like `services.xserver.windowManager.xmonad.haskellPackages` that could benefit from this.

We also need to deprecate `types.unspecified` due to its implicit and arbitrary merging behavior, and replace it with either `types.anything` _or_ `types.raw`.
