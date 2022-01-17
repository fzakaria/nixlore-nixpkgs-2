From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS modules: Add mkSuperOptionAlias and mkForEachSubModule.
Date: Mon, 17 Jan 2022 11:42:50 +0000
Message-ID: <152785.c1014429586@nixpkgs.nixlore.dev>
In-Reply-To: <152785@nixpkgs.nixlore.dev>
References: <152785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152785#issuecomment-1014429586
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Superoptions or _supermodules_

I've found another way to write supermodules that avoids the early merge problem. It is very similar to what you're introducing in this PR. Here's what I did:

In the submodule:

```nix
      options.systemConfig = lib.mkOption {
        internal = true;
        type = types.unspecified; # A function from module arguments to config.
       };

      config.systemConfig = { config, ... }: {
           systemd.services."hercules-ci-agent${suffix}" = {
           # ...
       }
```

In the parent module ("system" module):

```nix
systemArgs@{ config, lib, ... }:
let
  mergeSub =
    f: lib.mkMerge (map (sub: f (sub.systemConfig systemArgs)) (lib.attrValues config.services.hercules-ci-agents));
```

```nix
    config = {
      nix = mergeSub (c: c.nix);
      systemd = mergeSub (c: c.systemd);
      users = mergeSub (c: c.users);
    }
```

This sidesteps the early/double merging problem by returning a function in a type that doesn't merge.
The other problems are still solved "manually", but can be generalized.

The main difference comes from trying to implement supermodules as opposed to superoptions -- keeping the system-level options together, as in a module.
Like a normal system-level module, the supermodule can also access the system-level `config`, `pkgs`, etc.
Some improvements are still necessary to turn this into a generalizable solution:

1. Have a better type than `unspecified`.
1. Generate the `config` value. This is still necessary for laziness and efficiency and seems unavoidable. Thank you for clarifying the performance hazard.
   1. Writing it manually is error prone (and slightly repetitive). Specifically, if the module author makes a change that sets an option that's not below `nix`, `systemd`, `users` (in this example), the new value is silently ignored. This problem can be detected by generating an `assertions` value that checks whether the set of options paths is complete. `assertions` can be evaluated last, so shouldn't create a strictness problem.
       This does depend on `assertions`, which is a NixOS module, not a module system built-in. We'll want to implement [this](https://github.com/NixOS/nixpkgs/pull/97023#issuecomment-999639778) first.
   1. The projection `c: c.systemd` is a little simplistic, because it doesn't consider `mkIf`.

Also perhaps some other improvements are still possible, such as putting the supermodules in `_module`, accessing all submodule values through `options` instead.

Full example: https://github.com/hercules-ci/hercules-ci-agent/pull/359/files#diff-508731c212bbfef59eff41255fdb91a1e89bb82e9eadd6e7ddb4630f9ac30d14
