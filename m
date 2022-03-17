From: "charlesrocket" <charlesrocket@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Crystal fails to compile on macos
Date: Thu, 17 Mar 2022 22:45:08 +0000
Message-ID: <164648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164648
X-GitHub-Login: charlesrocket
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
`nix-shell -p crystal2nix --run crystal2nix` on macos 21E230

### Expected behavior
As described in docs

### Additional context
```
error: builder for '/nix/store/krfiihb7c99wk0f5ykq1xzh825yfxpym-crystal-1.0.0.drv' failed with exit code 2;
       last 10 log lines:
       > .......ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
       > ....ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
       > ....ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
       > ..ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
       > ..................ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
       > ....ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
       > ..ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
       > ....ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
       > .........ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
       > ....make: *** [Makefile:93: compiler_spec] Illegal instruction: 4
       For full logs, run 'nix log /nix/store/krfiihb7c99wk0f5ykq1xzh825yfxpym-crystal-1.0.0.drv'.
error: 1 dependencies of derivation '/nix/store/9z8aar3sab6ghrb7gjy02zlrmvfnrcsq-crystal-1.1.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/psf0s9m5gvgczlgnc75c8sh24avxdm75-crystal-1.2.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f0m0llnr3am1ip33x2dqdc9a9wyg7wr3-shards-0.16.0.drv' failed to build
```

```
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
...ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
..ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
............ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
..ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
.ld: warning: directory not found for option '-L/nix/store/naqxf0zirwx3jcb9j3lkyzanx4my0h90-crystal-1.0.0-lib/crystal'
```

### Metadata
```
these 2 paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/3iqq82lf6alaiyb8k2xqyxh4dvj3dc1l-DarwinTools-1
  /nix/store/51jc5ig0hz78vfq7p51f7c61fp6bqavl-nix-info
copying path '/nix/store/3iqq82lf6alaiyb8k2xqyxh4dvj3dc1l-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/51jc5ig0hz78vfq7p51f7c61fp6bqavl-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.4.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164648
