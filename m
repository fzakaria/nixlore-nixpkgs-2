From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] GitHub runners: configurable user, environment, and service overrides + multiple runners
Date: Tue, 07 Jun 2022 10:17:32 +0000
Message-ID: <176691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR contains 3 improvements to the `github-runner` NixOS module.

1. Add a `user` option so the `systemd` service can be run as specific user.
2. Add the `extraEnvironment` and `serviceOverrides` options, which allow you to augment the environment and the `systemd` service settings respectively. The latter is essential when you find the default sandboxing settings are too strict.
3. Add the `services.github-runners` configuration option, which allows you to start multiple runners.

All together, you can now write the following:


```nix
{
  services.github-runners = {
    runner1 = {
      enable = true;
      url = "https://github.com/repo/owner";
      name = "runner1";
      tokenFile = "/secrets/token1";
      user = "tester";
      extraEnvironment = {
        GIT_CONFIG = "/path/to/git/config";
      };
      serviceOverrides = {
        ProtectHome = false; # Allow the test user to access their home folder
      };
    };

    runner2 = {
      enable = true;
      url = "https://github.com/repo/owner";
      name = "runner2";
      tokenFile = "/secrets/token2";
      user = "tester";
    };
  };
}
```

Backwards compatibility is preserved with the old `services.github-runner = {...}` option which starts a single runner.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/176691
base-commit: ddb10345b1f3547272f2aacfc3c3d2b44969a7fd
