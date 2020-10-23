From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.pystray: mark linux only
Date: Fri, 23 Oct 2020 16:37:39 +0000
Message-ID: <101476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fails to build on Darwin and pyobjc-framework seems like a large collection of packages which should be treated specially and not be introduced one by one to nixpkgs.
```
installing
Executing pipInstallPhase
/private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-python3.8-pystray-0.16.0.drv-0/source/dist /private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-python3.8-pystray-0.16.0.drv-0/source
Processing ./pystray-0.16.0-py2.py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement pyobjc-framework-Quartz>=3.0; sys_platform == "darwin" (from pystray==0.16.0) (from versions: none)
ERROR: No matching distribution found for pyobjc-framework-Quartz>=3.0; sys_platform == "darwin" (from pystray==0.16.0)
builder for '/nix/store/a7xs4l3hvvqa54nvv865rcz81jws1jbr-python3.8-pystray-0.16.0.drv' failed with exit code 1
error: build of '/nix/store/a7xs4l3hvvqa54nvv865rcz81jws1jbr-python3.8-pystray-0.16.0.drv' failed
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101476
base-commit: cf068be825a4f135d0d1d17947174acb3cd079e7
