From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nginx: enable multiple proxyCachePath support
Date: Sat, 25 Mar 2023 15:28:32 +0000
Message-ID: <223085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223085
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Issue - https://github.com/NixOS/nixpkgs/issues/222934
Remove option proxyCache and add  multiple proxyCachePath support.

Example configuration:
```
  services.nginx = {
...
    proxyCachePath = {
      "default" = {
        enable = true;
        keysZoneName = "all_cache";
        keysZoneSize = "32m";
        useTempPath = true;
        inactive = "7d";
      };
      "test" = {
        enable = false;
        keysZoneName = "test";
        keysZoneSize = "32m";
        inactive = "14d";
      };
      "local" = {
        enable = true;
        keysZoneName = "CACHE";
        keysZoneSize = "64m";
        levels = "1:2:2";
        inactive = "3d";
      };
    };
...
  };

```
Result:
```
...
  proxy_cache_path /var/cache/nginx/default keys_zone=all_cache:32m levels=1:2 use_temp_path=on inactive=7d max_size=1g;
  proxy_cache_path /var/cache/nginx/local keys_zone=CACHE:64m levels=1:2:2 use_temp_path=off inactive=3d max_size=1g;
...
```
Thanks for your help @RaitoBezarius.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/223085
base-commit: 9448487d9f7056253ecadfdab7d7bdc638191de2
