From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenvBootstrapTools: drop no-longer-needed, now-broken cross clause
Date: Wed, 26 Apr 2023 07:17:34 +0000
Message-ID: <228281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228281
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Description of changes

The comment stating that "GCC has certain things built in statically" is no longer true as of https://github.com/NixOS/nixpkgs/pull/209870.  Moreover, as pointed out in https://github.com/NixOS/nixpkgs/pull/228130 this optionalString block no longer builds for pkgsCross.*.freshBootstrapTools.

###### Things done

Tested with:

```
nix build --impure \
  --expr 'with import ./pkgs/top-level/release-cross.nix { supportedSystems = [builtins.currentSystem]; }; builtins.mapAttrs (k: v: v.build) bootstrapTools'
```


- For platform(s)
- [x] aarch64
- [x] aarch64-musl
- [x] armv5tel
- [x] armv6l
- [x] armv6l-musl
- [x] armv7l
- [x] mips64el-linux-gnuabi64
- [ ] mips64el-linux-gnuabin32 (testing fix: https://github.com/NixOS/nixpkgs/pull/228296)
- [x] mipsel-linux-gnu
- [x] pogoplug4
- [x] powerpc64
- [x] powerpc64-musl
- [x] powerpc64le
- [x] powerpc64le-musl
- [x] riscv64
- [x] x86_64-musl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/228281
base-commit: 60a494b48147e96536b93803c0bbb9394cb95727
