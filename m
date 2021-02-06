From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] waypoint: 0.2.0 -> 0.2.1
Date: Sat, 06 Feb 2021 13:50:29 +0000
Message-ID: <112148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112148
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- General cleanup
- Restructured so make bin succeeds
- No need to destribute waypoint-entrypoint

Last time we had issues with the resulting binary not being able to successfully inject the `waypoint-entrypoint` without adding extra static flags.
(#103754)

![image](https://user-images.githubusercontent.com/9866621/107119902-671e2c80-6882-11eb-841e-9a00b7e3b382.png)

Using a more modern and maintained version of go-bindata resolved this issue.

@winpat if you could double check this works that'd be great but `waypoint build` and `waypoint up` with a the example project and no actual deploy target worked fine.

This version of go-bindata is also used by influxdb2.
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/servers/nosql/influxdb2/default.nix#L77-L91

Potentially it should replace the current version we're using for go-bindata. It's used by homebrew.

If that's desireable I suggest that be done in a separate PR as there are plenty of packages that use it and it'll probably need to go into staging.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS (x86_64)
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112148
base-commit: c858d0f63ad0a1e8d4e6d04ace7b29db719bf907
