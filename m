From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Reverted] Module-builtin assertions, disabling assertions and submodule assertions
Date: Wed, 22 Dec 2021 15:01:04 +0000
Message-ID: <97023.c999639778@nixpkgs.nixlore.dev>
In-Reply-To: <97023@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023#issuecomment-999639778
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The effect of this PR has made clear that we can't perform checks locally (entirely within small parts of the configuration), because it introduces strictness.

Instead, what we need is to have two global "phases". In the first phase, module evaluation happens exactly as it does now. It must not and can not depend on the checks. In the second phase, the checks are performed. This may still evaluate some parts that weren't evaluated during the first, but as said, won't refer back to the second phase to cause trouble.

While we can't enforce this in arbitrary Nix expressions, we can make this easy with the module system.
The first phase can be represented by a new `(evalModules x).lazyConfig`. The second will be represented by `(evalModules x).config`. The latter is defined as something like `builtins.seq (runChecks lazyConfig._module.checks) lazyConfig`, so nothing is duplicated.

Now it's impossible for modules/submodules to cause the problem, but we haven't actually wired up the checks from the submodules yet. Even without this, the change is already a positive because it standardizes the interface for writing checks and running checks without causing strictness issues.

Module authors could wire it up manually with something like

```
{
  config = mkIf cfg.enable {
    _module.checks = f options.services.foo.virtualHosts._module.checks;
  };
}
```

if we expose `_module` in `options`; similar to `value`, selecting `_module` instead of removing it.

Alternatively or additionally, we could automate this by scanning all options for submodules.


> `nodes` are defined to be the final system config of all defined nodes, [here](https://github.com/NixOS/nixpkgs/blob/9e6737710c4fb2613850e699178b23d54f1a3261/nixos/lib/build-vms.nix#L25-L41). The problem is that the node references its own config through the `nodes` value, which with the latest state of this PR triggers assertions, which of course depend on the nodes config itself, therefore the infinite recursion.

This won't be a problem with the above proposal, if the nodes are defined through `attrsOf submodule`.

If that's not feasible (I'd be surprised) the code could just use `lazyConfig` and do the `seq foo.config` on its own.

> A `triggerPath` will alleviate the problem since it would only trigger assertions at accessing of e.g. `system.build.toplevel`

This can still cause strictness issues that then can't be avoided. Assertions won't be able to use `toplevel`, which is not top level anyway. Image modules use it and you could reverse the toplevel and activation dependency for immutable systems. Another potential problem is that you could evaluate a configuration for only some options that do not include `toplevel` but should be checked nonetheless.
