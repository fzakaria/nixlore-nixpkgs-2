From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gambit: Fails to build since deterministically built gcc PR merge
Date: Wed, 19 May 2021 13:55:59 +0000
Message-ID: <123685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123685
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

gambit fails to build since commit 48c952c039b224ea4bde5afa6c9a9b88fa46e550 ( PR #112928 - stdenv: make a deterministically built gcc ).  Found by git bisect.

This is on Darwin.

**To Reproduce**

```
nix-build . -A gambit
```

**Expected behavior**

It builds.

**Screenshots**

```
this derivation will be built:
  /nix/store/dp954vrzrq27fgnh0dsi9b874vv1msyn-gambit-4.9.3.drv
building '/nix/store/dp954vrzrq27fgnh0dsi9b874vv1msyn-gambit-4.9.3.drv'...
unpacking sources
unpacking source archive /nix/store/argbv6rzp25h5qyspav4knmj8zgf0zdm-gambit-v4_9_3.tgz
source root is gambit-v4_9_3
setting SOURCE_DATE_EPOCH to timestamp 1549376765 of file gambit-v4_9_3/doc/gambit.txt
patching sources
configuring
configure: WARNING: unrecognized options: --enable-targets
checking build system type... x86_64-apple-darwin19.4.0
checking host system type... x86_64-apple-darwin19.4.0
checking target system type... x86_64-apple-darwin19.4.0
checking for gcc... /nix/store/4akw6n9a2f1cxwcwihzf1diblbyzhkkc-clang-wrapper-7.1.0/bin/gcc
checking whether the C compiler works... no
configure: error: in `/private/tmp/nix-build-gambit-4.9.3.drv-0/gambit-v4_9_3':
configure: error: C compiler cannot create executables
See `config.log' for more details
error: builder for '/nix/store/dp954vrzrq27fgnh0dsi9b874vv1msyn-gambit-4.9.3.drv' failed with exit code 77;
       last 10 log lines:
       > configuring
       > configure: WARNING: unrecognized options: --enable-targets
       > checking build system type... x86_64-apple-darwin19.4.0
       > checking host system type... x86_64-apple-darwin19.4.0
       > checking target system type... x86_64-apple-darwin19.4.0
       > checking for gcc... /nix/store/4akw6n9a2f1cxwcwihzf1diblbyzhkkc-clang-wrapper-7.1.0/bin/gcc
       > checking whether the C compiler works... no
       > configure: error: in `/private/tmp/nix-build-gambit-4.9.3.drv-0/gambit-v4_9_3':
       > configure: error: C compiler cannot create executables
       > See `config.log' for more details
       For full logs, run 'nix log /nix/store/dp954vrzrq27fgnh0dsi9b874vv1msyn-gambit-4.9.3.drv'.
```

**Notify maintainers**

Gambit: @thoughtpolice @raskin @fare 
gcc stdenv: @baloo 

**Metadata**

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.4.0, macOS 10.15.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(root): `"nixpkgs-20.09pre240394.ca3fa9c32a4"`
 - nixpkgs: `/nix/store/6dwr7zpzbhhfwna0wr7i8073gz1vnarc-source`

Maintainer information:

```yaml
attribute:
- gambit
- gcc
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123685
