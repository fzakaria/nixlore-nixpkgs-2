From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvlc: build broken
Date: Wed, 26 Jan 2022 12:39:38 +0000
Message-ID: <156853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156853
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Compilation of libvlc fails with a fatal error: openssl/ssl.h: No such file or directory

### Steps To Reproduce
I just managed to import my classic configuration into a pure flake setup.
After that I declared the master branch as the input and issued a nixos-rebuild.

### Expected behavior
A normal build.

### Additional context
Relevant log section:
```
In file included from /nix/store/pwq20z3g33dnlb8xp3c1yqg0zziikah3-live555-2022.01.21/include/liveMedia/RTPInterface.hh:30,
                 from /nix/store/pwq20z3g33dnlb8xp3c1yqg0zziikah3-live555-2022.01.21/include/liveMedia/RTPSource.hh:28,
                 from /nix/store/pwq20z3g33dnlb8xp3c1yqg0zziikah3-live555-2022.01.21/include/liveMedia/MultiFramedRTPSource.hh:26,
                 from /nix/store/pwq20z3g33dnlb8xp3c1yqg0zziikah3-live555-2022.01.21/include/liveMedia/JPEG2000VideoRTPSource.hh:23,
                 from /nix/store/pwq20z3g33dnlb8xp3c1yqg0zziikah3-live555-2022.01.21/include/liveMedia/liveMedia.hh:26,
                 from access/live555.cpp:59:
/nix/store/pwq20z3g33dnlb8xp3c1yqg0zziikah3-live555-2022.01.21/include/liveMedia/TLSState.hh:34:10: fatal error: openssl/ssl.h: No such file or directory
   34 | #include <openssl/ssl.h>
      |          ^~~~~~~~~~~~~~~
compilation terminated.
```
### Notify maintainers

@AndersonTorres

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.93, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - channels(root): `"nixos-22.05pre347947.689b76bcf36"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156853
