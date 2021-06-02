From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: memoryAllocator: error while loading shared libraries: libstdc++.so.6
Date: Wed, 02 Jun 2021 19:37:08 +0000
Message-ID: <125415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125415
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Error running ping with enable memoryAllocator provider:
```
/run/wrappers/bin/ping: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```

**To Reproduce**
Add to configuration:
```
environment.memoryAllocator.provider = "jemalloc";
```
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.22-hardened1, NixOS, 21.11.git.22bc080cadc (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-21.05pre289039.d1601a40c48"`
 - channels(lf): `"nixpkgs-1903-19.03.173691.34c7eb7545d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125415
