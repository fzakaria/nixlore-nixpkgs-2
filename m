From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] backblaze-b2: 2.1.0 -> 2.4.0
Date: Fri, 30 Apr 2021 09:24:55 +0000
Message-ID: <121250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121250
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Help wanted
Let me explain, what I did. I updated backblaze-b2. It turned out it needed the older setuptools_acm (fortunately we keep it for old Python). I injected it will callpackage. Then it cried it cannot determine the package version, because we used neither pip, nor raw git. So I changed the src to fetchPypi. Now it makes is to the installPhase, but fails with:
```
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/build/b2-2.4.0/dist /build/b2-2.4.0
Processing ./b2-2.4.0-py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement b2sdk<2.0.0,>=1.7.0 (from b2)
ERROR: No matching distribution found for b2sdk<2.0.0,>=1.7.0
```
I don't know why it happens, `b2sdk` is clearly passed in on line 14. I'll have a look at it later, but if anybody had already encountered this before, it might be simple for them.

Maintainers: @hrdinka @kevincox

###### Motivation for this change
Fix the package as its dependencies have already already been updated (closes #121221).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121250
base-commit: aacbc7385c5757a20b9b3ec172e58e7bc1039257
