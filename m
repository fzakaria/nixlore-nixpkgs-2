From: "dsanson" <dsanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs.haskell.packages.ghcjs.diagrams-lib fails to build on OSX
Date: Sat, 18 Jul 2020 22:51:45 +0000
Message-ID: <93446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93446
X-GitHub-Login: dsanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The haskell package diagrams-lib fails to build on OSX, using GHCJS. The underlying problem appears to be that hfsevents fails to build.

**To Reproduce**
Steps to reproduce the behavior:
`nix-build -A nixpkgs.haskell.packages.ghcjs.diagrams-lib`

**Expected behavior**
A successful build.

**Screenshots**
```
Building hfsevents-0.1.6...
haddockPhase
Warning: No documentation was generated as this package does not contain a
library. Perhaps you want to use the --executables, --tests, --benchmarks or
--foreign-libraries flags.
installing
Setup: No executables and no library found. Nothing to do.

builder for '/nix/store/gxj7nwd8ci066p8nzly11ckx053l331z-hfsevents-0.1.6.drv' failed with exit code 1
cannot build derivation '/nix/store/ahbh2b2q86336rqhczgf6qjb2i97iwsq-fsnotify-0.3.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w8k9824i6xnghwj0zdx3xw46i7xlmz94-diagrams-lib-1.4.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/w8k9824i6xnghwj0zdx3xw46i7xlmz94-diagrams-lib-1.4.3.drv' failed
```

**Additional context**
It builds fine on the same machine using GHC. 

**Notify maintainers**
?

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS 10.15.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(desanso): `"darwin, nixpkgs-20.09pre235020.24b55081f5f"`
 - channels(root): `"darwin, nixpkgs-20.09pre235020.24b55081f5f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93446
