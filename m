From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS always imports all modules
Date: Fri, 10 Sep 2021 22:52:46 +0000
Message-ID: <137168.c917257915@nixpkgs.nixlore.dev>
In-Reply-To: <137168@nixpkgs.nixlore.dev>
References: <137168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137168#issuecomment-917257915
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is gathering more attention than I expected.

@jbalme That's a correct intuition for why we can't fix this with a localized change in the module system in `nixpkgs/lib`.

@rnhmjoj Thanks!

It seems that these efforts were cut short because of flakes. Flakes are a fairly low level system of distributing expressions, not modules specifically. Flakes solve a problem that is largely independent: moving the files, whereas the performance can be fixed by refactoring the files. Such refactoring needs to happen before the modules can be moved, so it is not a wasted effort.

That said, I do think we tend to underestimate the value of having a somewhat coherent distribution of modules. We'll lose that if we switch entirely. Making broad changes to the NixOS modules will be much more painful because all the individual maintainers need to reinvent the such migrations. Flakes could be extended with versioning features perhaps to relieve some of the pain. Per-repo tooling is also a big cost.

------

_What my issue is about_

Basically, [RFC 22](https://github.com/NixOS/rfcs/pull/22) can be picked up. I've considered working on this issue in coming December, but the restructuring technique employed should be agreed on for such an effort to be effective. I'll describe the steps summarily here:

The first goal is to provide a new entrypoints into NixOS that do not make use of the complete module list. I'd probably start with a module that builds `/etc` and `toplevel`, which seem to be some of the least optional aspects of what NixOS can hypothetically be.

To bring the _`imports` closure_ down to this minimum, I may encounter some dependencies on modules that are not essential to `/etc` and `toplevel`. These dependencies can be inverted, using new options if necessary. An alternative technique is to check `options?foo.bar` before defining anything (`optionals`, not `mkIf`!), but this is far less preferable. I believe this technique is only appropriate for out-of-tree compatibility logic.

With this core in place, new features can be refactored to make their closures minimal too.

Eventually, `services` can be added, with its infamously inefficient `enable` options. Instead of trying to model the problem in the module system somehow, I suggest moving away from this pattern. This can be done in a backwards compatible way. `lib.nixosSystem` will continue to function the way it does.

_An illustration of what the `imports` relation looks like (arrows between boxes) and how they're referenced (arrows without boxes)._

```
nixosConfigurations.my-laptop
          │
          │
          │
          └────────►lib.nixosSystem
                           │
                           │
                           │
                           │       ┌──────────────────┐      ┌───────────────────────────┐
                           └───────► modules-list.nix ├──────► services/foo/optional.nix │
                                   └──────────────────┘      └─┬───────────▲─────────────┘
                                                               │           │
                                             ┌─────────────────┘           │
 nixosConfigurations.some-server             │                             │
        │ │                        ┌─────────▼────────┐      ┌─────────────┴─────────────┐
        │ │                        │ systemd.nix      │      │ services/foo/default.nix  │
        │ │                        └─────────┬────────┘      └─────────────▲─────────────┘
        │ └────────►lib.nixosCore            │                             │
        │                  │                 │                             │
        │                  │                 │                             │
        │                  │       ┌─────────▼────────┐                    │
        │                  └───────► etc.nix          │                    │
        │                          └──────────────────┘                    │
        │                                                                  │
        │                                                                  │
        └──────────────────────────────────────────────────────────────────┘
```

Notable changes when applying this pattern
 - The nixos configuration of some-server needs to reference the `foo` service via `imports`, because it doesn't use `modules-list.nix`
 - The foo module was moved to `foo/optional.nix`. `foo/default.nix` imports `foo/optional.nix` and enables it. This is a low tech way to avoid having to enable services twice (imports, enable). A fancier solution is outside the scope, because it can be applied later with little effort.
 - Leaving `systemd.nix` out of `nixosCore` seems like wishful thinking today, but it lowers the bar for experimentation. The next init system tinkerer won't have to extract or reinvent `/etc`. Let's not focus on this though. It's more important that other system services can be included similarly.
 - Speaking of including other services. Sometimes we don't want to enable them, in which case we can either
     - depend on an extracted interface (`options` in a separate module)
     - only set the relevant `config` entries as follows `optionals (options?services.someOptionalService) { services.someOptionalService.settings.foo.bar = true; }` to avoid the otherwise problematic undeclared option errors

There's a couple of solutions and non-issues that I'm forgetting to write about right now.

------

_What's next?_

I'm glad I've shared my ideas, but I won't be able to spend much time at all on it in the coming months. On the plus side, this means that if you want to give it a go, it won't be a duplicated effort. Not that it would matter, because it's probably a good learning experience.
