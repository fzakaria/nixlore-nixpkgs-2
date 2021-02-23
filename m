From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkg-provided OpenBLAS seems completely broken
Date: Tue, 23 Feb 2021 01:43:04 +0000
Message-ID: <114056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114056
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Any program trying to use OpenBLAS seems to fail spectacularly.

**To Reproduce**
I made a reproduction repository [here](https://github.com/Fuuzetsu/broken-nix-openblas/tree/bcc7568096dd82f7a5463ade7383424de465c5ac). Please see the README.

Roughly:
Steps to reproduce the behavior:
1. Write any program that uses libopenblas.so: I proved a trivial fortran program in the repro to avoid any FFI weirdness.
2. Try run it, get strange result or segfault.
3. Build your own libopenblas.so, run the exact same program with it instead (via LD_LIBRARY_PATH): get the expected result.

**Expected behavior**
No segfault, no strange behaviour.

**Additional context**
I have tried building the nixpkgs-defined OpenBLAS myself when I tried adding debug symbols and the result was the same: so perhaps it is not a hydra problem or anything like that but the definition problem.

**Notify maintainers**
@ttuegel 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.99, NixOS, 21.05.git.6739ee70216 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-17.09.3269.14f9ee66e63"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

I have also tried on an Ubuntu bionic system with nix-provided OpenBLAS with the exact same result. I have initially found the issue on OpenBLAS 0.3.10. After updating to 0.3.13 (most recent) via newer nixpkgs, no improvement. The issue was initially found through a completely different program that was found to work well on MacOS, Ubuntu, Debian but failed with nixpkgs-provided OpenBLAS.

Maintainer information:
```yaml
- openblas
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114056
