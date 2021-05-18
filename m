From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvmPackages_11.compiler-rt: fix build on x86_64-darwin
Date: Tue, 18 May 2021 14:37:58 +0000
Message-ID: <123524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123524
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amendment to changes in 56fcbcd1543188fcc855df7e79fee0a8df259681.

###### Motivation for this change

llvmPackages_11.compiler-rt is broken on staging-next, see [Hydra](https://hydra.nixos.org/build/143101833).

The diff is slightly more confusing than it could be, since it's an amendment to an earlier commit. To see the logical diff use:
```
git diff c99904e11307cbade607ad855a29f07694762f37 82a616d815fa452168c9009697a00d43481c9453 -- pkgs/development/compilers/llvm/11
```
Tested up to llvmPackages_11.libcxx for both x86_64-darwin native and x86_64-darwin->aarch64-darwin cross. I'm building aarch64-darwin native, but it will take a few hours to test and I want to unblock staging-next.

I'm not as confident as I would like to be about the state of llvm bootstrapping on darwin, but at least this contains the interesting logic to aarch64-darwin.

cc @Ericson2314 @NixOS/release-engineers

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123524
base-commit: f7a112f6c44b95d0af2954942fb10c39fdd478f8
