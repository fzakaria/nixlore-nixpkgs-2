From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/sudo: add option execWheelOnly
Date: Wed, 05 May 2021 11:19:31 +0000
Message-ID: <121791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121791
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
By setting the executable's group to wheel and permissions to 4510, we make sure that only members of the wheel group can execute sudo.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I don't know if this is a thing we want in NixOS since it seems very non-standard. But I want to hear people's opinions on it.

One problem is that if users that aren't members of wheel try to run sudo, they will find `/run/current-system/sw/bin/sudo` because they don't have permissions to execute `/run/wrappers/bin/sudo` and then sudo will print
```
sudo: /run/current-system/sw/bin/sudo must be owned by uid 0 and have the setuid bit set
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121791
base-commit: c98bdda0aea79c9317abda3519bc8bd458f82629
