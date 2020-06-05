From: "chuwy" <chuwy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rq: fix build on darwin
Date: Fri, 05 Jun 2020 09:15:09 +0000
Message-ID: <89527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89527
X-GitHub-Login: chuwy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`rq` could be built on macOS Mojave. The build is failing with following error:
```
cargo:warning=libgit2/src/path.h:430:10: fatal error: 'iconv.h' file not found
...
warning: build failed, waiting for other jobs to finish...
error: build failed
builder for '/nix/store/akdda7ya5mysclcrjmgjyscysbx5dp0v-rq-1.0.2.drv' failed with exit code 101
error: build of '/nix/store/akdda7ya5mysclcrjmgjyscysbx5dp0v-rq-1.0.2.drv' failed
```
Just copied the fix from similar PR: https://github.com/NixOS/nixpkgs/pull/36179

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89527
base-commit: c9057b3751a604ba009a85acc45dde06c919886e
