From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] modules-closure.sh: rewrite to use modinfo
Date: Tue, 29 Dec 2020 10:00:23 +0000
Message-ID: <107871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107871
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Should fix https://github.com/NixOS/nixpkgs/issues/60416 (leakage of information from the building system), because `modinfo` only looks at the dependency information in the modules themselves.
Because `modinfo` only lists direct dependencies, we have to compute the closure ourselves with this approach.


Assumptions in the current implementation:
* every kernel module has one and only one name (where name is what `modinfo -F name` produces) 

There are two additional assumptions I *did not make*, but which *could* be used to simplify the code if they hold:
* there are no cycles in the module dependency graph
* `modinfo -F depends` produces unique names (which do not resolve to several modules)

This should produce bit-for-bit identical results compared to the old version (unless you have modules / module options on your kernel cmdline of course). You can (and should) check that with `diffoscope`.

###### Things done

So far I tested this on my local system.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107871
base-commit: 8aaba2790df85abff58bc7815076aef84743b349
