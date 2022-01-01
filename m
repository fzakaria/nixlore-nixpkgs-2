From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS modules: Add mkSuperOptionAlias and mkForEachSubModule.
Date: Sat, 01 Jan 2022 14:00:56 +0000
Message-ID: <152785.c1003562902@nixpkgs.nixlore.dev>
In-Reply-To: <152785@nixpkgs.nixlore.dev>
References: <152785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152785#issuecomment-1003562902
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about `exportOptionsUnderConfig`. It doesn't seem right, to return options there.

What does a module return?

a. Since RFC42, we've cleaned up the return "config" so that it is (usually) ready to be used for config file generation. `exportOptionsUnderConfig` seems like a step in the other direction.

b. In existing submodules that have logic in them, the returned value is (conceptually) limited to one or two option values.

c. With this PR, we'll be "returning" definitions to merge elsewhere; not really a well-defined value, but more like a side effect, so to speak.

In one design, we could give submodules complete control over their return value. This allows a submodule to be more explicit in case of (b), although the resulting encapsulation makes troubleshooting in a repl a bit harder. The same facility could implement (c), but I don't like that the module author has to deal with a new "definition set" type that can only be used in one way anyway.

In another design, we could make "supermodules" an integrated feature that seems to fully capture the use case. From a module author perspective, it could look like:

`acme.nix`
```nix
{
  options.security.acme.certs = mkOption {
    type = attrsOf (submodule ({ config, name, ... }: {
      options.webroot = .....;
      super = { # supermodules section. Fixed field like `options`, attrset of configs
        system = { # config to apply at the system level
          services.systemd.services."acme-${name}" = {
            # ...
          };
        };
      };
    }));
  };
}
```

`nixos.nix`/`nix-darwin.nix`
```nix
{
  applySupermodules = "system"; # applies all `super.system` supermodules.
  options = .....;
  config = .....;
}
```

This is achievable with the following changes:
 - two new fields for the module syntax
 - keep track of `config._module` out-of-band instead of throwing it away when converting `config` to the submodule value. We have to do this for built-in assertions and warnings anyway (https://github.com/NixOS/nixpkgs/pull/97023#issuecomment-999639778); may as well do it for supermodules
 - a solution for restricting the "write scope" of supermodules

The latter is important for laziness. Without it, the module system will recurse infinitely, as it tries to determine which submodules exist. To determine the set of all system-level defs, you'd have to evaluate all submodules, but in order to know which submodules exist, you'd need to know all system-level defs. This recursion needs to be restricted. One way to achieve this is by requiring the module author to specify which options can be set via supermodules, as you've shown in your example (`config.aggregate = /*...*/`). This gets the job done, but it would be nicer if the module author didn't have to specify this. We could take this information from the `imports` graph, paired with some logic that can also be used for `imports` hermeticity checking, which was identified to be useful for https://github.com/NixOS/rfcs/pull/78.

So this PR seems to provide an intermediate solution for part of the problem that will not be part of the final solution, unless I'm wrong about the feasibility of the design I've written about here.
