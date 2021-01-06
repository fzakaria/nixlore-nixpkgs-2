From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Static linking protobuf for gnu64/musl64 fails due to libstdc++.so link attempt
Date: Wed, 06 Jan 2021 00:31:11 +0000
Message-ID: <108534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108534
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: I am also getting this now trying to build in CI under Linux

**To Reproduce**
```
nix build nixpkgs.pkgsCross.gnu64.pkgsStatic.protobuf
```
```
nix build nixpkgs.pkgsCross.musl64.pkgsStatic.protobuf
```
**Screenshots**
```
$ nix build nixpkgs.pkgsCross.gnu64.pkgsStatic.protobuf
builder for '/nix/store/fcrycfc8irav81mz35sx2ypfdixaaygb-protobuf-3.14.0-x86_64-unknown-linux-musl.drv' failed with exit code 2; last 10 log lines:
  libtool: warning: '/nix/store/62flvyknnhx2xc6f3clqqrc206b3417g-x86_64-unknown-linux-musl-stage-final-gcc-debug-10.2.0-lib/x86_64-unknown-linux-musl/lib/libstdc++.la' seems to be moved
  x86_64-unknown-linux-musl-ar: `u' modifier ignored since `D' is the default (see `U')
    CXXLD    protoc
  /nix/store/d7rvcl3n163il4848wx7vblpbgv4nhsw-x86_64-unknown-linux-musl-binutils-2.34/bin/x86_64-unknown-linux-musl-ld: attempted static link of dynamic object `/nix/store/62flvyknnhx2xc6f3clqqrc206b3417g-x86_64-unknown-linux-musl-stage-final-gcc-debug-10.2.0-lib/x86_64-unknown-linux-musl/lib/../lib64/libstdc++.so'
  collect2: error: ld returned 1 exit status
  make[2]: *** [Makefile:3892: protoc] Error 1
  make[2]: Leaving directory '/private/tmp/nix-build-protobuf-3.14.0-x86_64-unknown-linux-musl.drv-0/source/src'
  make[1]: *** [Makefile:1874: all-recursive] Error 1
  make[1]: Leaving directory '/private/tmp/nix-build-protobuf-3.14.0-x86_64-unknown-linux-musl.drv-0/source'
  make: *** [Makefile:1781: all] Error 2
[2 built (1 failed), 11 copied (204.3 MiB), 40.0 MiB DL]
error: build of '/nix/store/fcrycfc8irav81mz35sx2ypfdixaaygb-protobuf-3.14.0-x86_64-unknown-linux-musl.drv' failed
```
```
$ nix build nixpkgs.pkgsCross.musl64.pkgsStatic.protobuf
builder for '/nix/store/fcrycfc8irav81mz35sx2ypfdixaaygb-protobuf-3.14.0-x86_64-unknown-linux-musl.drv' failed with exit code 2; last 10 log lines:
  libtool: warning: '/nix/store/62flvyknnhx2xc6f3clqqrc206b3417g-x86_64-unknown-linux-musl-stage-final-gcc-debug-10.2.0-lib/x86_64-unknown-linux-musl/lib/libstdc++.la' seems to be moved
  x86_64-unknown-linux-musl-ar: `u' modifier ignored since `D' is the default (see `U')
    CXXLD    protoc
  /nix/store/d7rvcl3n163il4848wx7vblpbgv4nhsw-x86_64-unknown-linux-musl-binutils-2.34/bin/x86_64-unknown-linux-musl-ld: attempted static link of dynamic object `/nix/store/62flvyknnhx2xc6f3clqqrc206b3417g-x86_64-unknown-linux-musl-stage-final-gcc-debug-10.2.0-lib/x86_64-unknown-linux-musl/lib/../lib64/libstdc++.so'
  collect2: error: ld returned 1 exit status
  make[2]: *** [Makefile:3892: protoc] Error 1
  make[2]: Leaving directory '/private/tmp/nix-build-protobuf-3.14.0-x86_64-unknown-linux-musl.drv-0/source/src'
  make[1]: *** [Makefile:1874: all-recursive] Error 1
  make[1]: Leaving directory '/private/tmp/nix-build-protobuf-3.14.0-x86_64-unknown-linux-musl.drv-0/source'
  make: *** [Makefile:1781: all] Error 2
[0 built (1 failed)]
error: build of '/nix/store/fcrycfc8irav81mz35sx2ypfdixaaygb-protobuf-3.14.0-x86_64-unknown-linux-musl.drv' failed
```
**Notify maintainers**

@LnL7 @ryan4729 @matthewbauer

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.2.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.9`
 - channels(spease): `"nixpkgs-21.03pre261451.f53c431645d, darwin"`
 - channels(root): `"darwin, nixpkgs-21.03pre261451.f53c431645d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: protobuf
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108534
