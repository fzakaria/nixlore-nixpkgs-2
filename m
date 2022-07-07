From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A function `rebuildDependencyClosure` that produces an efficient closure for offline rebuilds
Date: Thu, 07 Jul 2022 13:53:29 +0000
Message-ID: <180529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180529
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Some tests need to build configuration files and such in the sandbox. Currently, we manually list packages as extra dependencies in such tests, e.g.

https://github.com/NixOS/nixpkgs/blob/dbf41bb61478283a3e1adc2f2d87d54723af445f/nixos/tests/installer.nix#L320-L353

This tends to bitrot.

A current alternative is to provide all of the build closure's outputs and sources. This doesn't bitrot, but it includes many paths that aren't used, such as ~10G of unpacked llvm sources.

Instead, I propose to write a function that produces a closure that is specifically suited for a particular rebuild.

```nix
rebuildDependencyClosure =
  { base # derivation representing a current or old version of a package, configuration `toplevel`, etc
  , next # derivation representing a new version of a package, an altered configuration, etc
  }:
    # ...
    # 1. compute which derivations are in next but not in base (by .drv store path)
    # 2. write all the referenced outputs of those derivation to a file in `$out`
```

While this building block may have a use case in the package set, the main use case will be in NixOS tests.
This can be facilitated by a new NixOS module that adds the required dependencies to `system.extraDependencies`.

Here's a draft of the interface:

```nix
{ extendModules, lib, ... }:
let
  fixupRecursion = {
    # avoid infinite recursion in the variations below
    system.extraDependencies = lib.mkForce [];
  };

  variation = { ... }: {
    options = {
      base = mkOption {
        type = extendModules { modules = [ fixupRecursion ]; };
        # no default; use regular system if unset
        visible = "shallow";
        description = mdDoc ''
          Optional configuration for the purpose of minimizing the build closure that this system retains.

          Often the regular system configuration is a suitable base configuration and you only need to set `next`.

          For example, if your configuration (the parent of this option) does include some package, you may want to avoid adding the build dependencies of that package. By adding it not just in `next` but also in `base`, the algorithm knows that it doesn't have to rebuild the package. Note that you should add the package in `next` as well. If you need the system to _reconfigure_ itself offline, also add some configuration to `next`.

          For testing a service this may looks as follows

          ```nix
            {
              # regular config does not enable the service
              system.extraDependencyVariations.default.base = {
                services.foo.enable = true;
              };
              system.extraDependencyVariations.default.next = {
                services.foo.enable = true;
                services.foo.settings.xyz = "dummy value";
              };
            }
          ```
        '';
      };
      next = mkOption {
        type = extendModules { modules = [ fixupRecursion ]; }; # or extend `base`?
        # no default, because unchanged config is not useful. Some config must be set by configuration author
        description = ''
          Additions to the configuration for which the build dependencies are computed so that similar configuration changes can be built offline.

          For testing a service, this may look as follows:
          ```nix
            {
              # regular config
              services.foo.enable = true;
              system.extraDependencyVariations.default.next = {
                services.foo.settings.xyz = "dummy value";
              };
            }
          ```
        '';
        visible = "shallow";
      };
    };
  };
in
{
  system.extraDependencyVariations = mkOption {
    type = lazyAttrsOf (submodule variation);
    description = ''
      A set of updated configurations to ensure that the system can regenerate itself offline in certain ways.

      Each variation comes with evaluation overhead, so we recommend to make as many changes as possible in `system.extraDependencyVariations.default.next`
    '';
  };
}
```



**Metadata**

* homepage URL:
* source URL:
* license: mit, bsd, gpl2+ , ...
* platforms: unix, linux, darwin, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180529
