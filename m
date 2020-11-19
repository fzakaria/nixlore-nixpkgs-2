From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-persistenced can't be built. rpc.h not found
Date: Thu, 19 Nov 2020 22:05:26 +0000
Message-ID: <104315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104315
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When trying to enable hardware.nvidia.persistenced, nixos-rebuild switch results in the following error:
```

error: --- Error ------------------------------------------------------------------------- nix
builder for '/nix/store/b3nqq2njbqnsrkrxm6k9dk6yj8cfwvi2-nvidia-persistenced-455.28.drv' failed with exit code 2; last 10 log lines:
  /nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/features.h:187:3: warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-Wcpp]
    187 | # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
        |   ^~~~~~~
  In file included from nvidia-persistenced.h:33,
                   from command_server.c:32:
  nvpd_rpc.h:9:10: fatal error: rpc/rpc.h: No such file or directory
      9 | #include <rpc/rpc.h>
        |          ^~~~~~~~~~~
  compilation terminated.
  make: *** [Makefile:138: _out/Linux_x86_64/command_server.o] Error 1
error: --- Error ------------------------------------------------------------------------- nix
1 dependencies of derivation '/nix/store/aa6ik2dbp86vc1rky7x8mqdbaqgiz25c-man-paths.drv' failed to build
error: --- Error ------------------------------------------------------------------------- nix
1 dependencies of derivation '/nix/store/h9mlk4vzpwr0qph7y43c88zxhvnmh9gr-nvidia-persistenced-455.28_fish-completions.drv' failed to build
error: --- Error ------------------------------------------------------------------------- nix
1 dependencies of derivation '/nix/store/qb3awwjkmhiqy5j32kgw4p8i904ax8xx-system-path.drv' failed to build
error: --- Error ------------------------------------------------------------------------- nix
1 dependencies of derivation '/nix/store/pavgiwfvka05c4m8q6mgghdn2n7fwi9f-unit-nvidia-persistenced.service.drv' failed to build
error: --- Error ------------------------------------------------------------------------- nix
1 dependencies of derivation '/nix/store/v7fv9058wj5f36lr1xcxrjnhg0zxdwh1-nixos-system-moxps-21.03.20201025.2462947.drv' failed to build

```
**To Reproduce**
Steps to reproduce the behavior:
1. in your configuration.nix set hardware.nvidia.persistenced to true
2. Run nixos-rebuild switch
3. Get the error

**Expected behavior**
No error

**Additional context**
A very similar issue happens in RHEL-8 apparently, and there seems to be a solution for it:
https://github.com/NVIDIA/nvidia-persistenced/issues/5#issuecomment-730542327

**Notify maintainers**
@abbradar I saw you in the maintainer-list of persistenced.nix. Would you mind having a look at this?

**Metadata**

this path will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/hfvjs6abgzadrv9f387v1ip5mr206jh9-bash-interactive-4.4-p23-dev
copying path '/nix/store/hfvjs6abgzadrv9f387v1ip5mr206jh9-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 21.03.20201025.2462947 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20201020_e0ca98c`
 - channels(root): `"nixos-21.03pre252083.2deeb58f494"`
 - channels(moritz): `"home-manager"`
 - nixpkgs: `/nix/store/pb6cm8afpna89fdxf7y96kk6jqa70ki4-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104315
