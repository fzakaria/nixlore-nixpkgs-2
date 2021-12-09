From: "nifoc" <nifoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issue building nodejs-16_x.x86_64-darwin
Date: Thu, 09 Dec 2021 22:11:04 +0000
Message-ID: <149931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149931
X-GitHub-Login: nifoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nodejs-16_x.x86_64-darwin` does not build. See [Hydra](https://hydra.nixos.org/build/161094289#tabs-summary).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to build/install `nodejs-16_x`
2. See the build fail with:

```
error: builder for '/nix/store/8d9qf5mvbspmjwn440why63j03sp7xqy-nodejs-16.13.1.drv' failed with exit code 2;
       last 10 log lines:
       > /nix/store/2dlfw9s2ypb0s245g3yrq29p6rvlwsky-Libsystem-1238.60.2/include/CommonCrypto/CommonRandom.h:35:9: error: unknown type name 'CCCryptorStatus'
       > typedef CCCryptorStatus CCRNGStatus;
       >         ^
       > ../deps/openssl/openssl/crypto/rand/rand_unix.c:385:47: error: use of undeclared identifier 'kCCSuccess'
       >     if (CCRandomGenerateBytes(buf, buflen) == kCCSuccess)
       >                                               ^
       > 2 errors generated.
       > make[1]: *** [deps/openssl/openssl.target.mk:886: /private/tmp/nix-build-nodejs-16.13.1.drv-0/node-v16.13.1/out/Release/obj.target/openssl/deps/openssl/openssl/crypto/rand/rand_unix.o] Error 1
       > rm e1da146381dd9f1a7ed9a4ea14428d0a896ac4ce.intermediate
       > make: *** [Makefile:110: node] Error 2
       For full logs, run 'nix log /nix/store/8d9qf5mvbspmjwn440why63j03sp7xqy-nodejs-16.13.1.drv'.
```

### Expected behavior
It should build successfully.

### Notify maintainers
@marsam @gilligan @cko @goibhniu

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(daniel): `"home-manager"`
 - channels(root): `"nixpkgs-21.11pre330734.5cb226a06c4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/149931
