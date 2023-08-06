From: "sagar-chandarana" <sagar-chandarana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: no `imports` in the default case of specialisation
Date: Sun, 06 Aug 2023 14:00:19 +0000
Message-ID: <247521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247521
X-GitHub-Login: sagar-chandarana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```
({ lib, config, pkgs, ... }: {
  config = lib.mkIf (config.specialisation != {}) {
    imports = [ ... ];
  };
})

```
### Context

Each `specilisation.<>.configuration` can have `imports`, however, not the default case.

- I am not sure from a design perspective, if it makes sense to have such a limitation.
- There is no way to declare a certain specilisation as the default. Otherwise, this would not be an issue.

My usecase is to create multiple contexts on my laptop for personal, work, business and financial usage. These contexts do not have root access, and have separate encrypted datasets. The configurations for these contexts are elaborated into modules. Also root user is separated out in a specilisation via a module.

In my current setup, the default context does not have any user, it just gets stuck at the login screen. Since I am not able to import modules in there, I am not using it for any context at all. For now I have resorted to `boot.loader.grub.default` pointing to the specilisation I want booted by default.

### Proposal

Have a `default` specilisation instead of the current `config.specialisation != {}` which allows following possibilities -

`specilisation.default.configuration = { imports = [ ... ]  }`;

Or even better,

`specilisation.default = specilisation.<some-other-specilisation>`, this way it's very easy to switch the default booted configuration at any time.

### Notify maintainers

Please help me find maintainers of the specilisation features.

### Somewhat relevant issue

 #247507

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.42, NixOS, 23.05 (Stoat), 23.05.20230804.9652a97`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247521
