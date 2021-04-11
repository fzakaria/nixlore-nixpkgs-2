From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wine{Unstable,Staging}: 6.5 -> 6.7
Date: Sun, 11 Apr 2021 18:54:34 +0000
Message-ID: <119181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119181
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upstream update.
The 6.6 release also includes "Mono engine updated to version 6.1.1, with upstream updates." - I assume we don't want that for the stable version, so I changed the `inherit` into a fresh attribute.

@avnik Thoughts?

###### Things done

```
$ nixpkgs-review wip
[...]
11 packages updated:
lutris lutris lutris-original pipelight wineUnstable (6.5 → 6.6) winePackages.unstable (6.5 → 6.6) wineStaging (6.5-staging → 6.6-staging) wine-staging (6.5-staging → 6.6-staging) winePackages.staging (6.5-staging → 6.6-staging) wineWowPackages.unstable (6.5 → 6.6) wineWowPackages.staging (6.5-staging → 6.6-staging)
[...]
9 packages built:
lutris lutris-free lutris-unwrapped pipelight wineStaging winePackages.staging wineUnstable wineWowPackages.staging wineWowPackages.unstable
```

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119181
base-commit: df57532baf20c5cff73411f56d47befb51834866
