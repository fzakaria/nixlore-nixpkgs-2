From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: separateDebugInfo causes impurity (ca-derivations)
Date: Tue, 13 Sep 2022 21:39:22 +0000
Message-ID: <151475.c1245980238@nixpkgs.nixlore.dev>
In-Reply-To: <151475@nixpkgs.nixlore.dev>
References: <151475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151475#issuecomment-1245980238
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding of the issue: minor changes to .nix expression cause Build ID to change. Example package is `glibc` (common dependency for almost everything on linux). Build ID is calculated based on output binary (before binary is stripped or rewritten into content-addressed). When debug info is enabled (say, via `separateDebugInfo`) Build ID frequently includes $out.

Example reproducer:

```
$ nix build --out-link ca-default --impure --expr 'with import ./. { config = { contentAddressedByDefault = true; }; }; glibc.out'
$ nix build --out-link ca-tweaked --impure --expr 'with import ./. { config = { contentAddressedByDefault = true; }; }; (glibc.overrideAttrs (oa: { UNUSED = "42";  })).out'
```

```diff
$ diffoscope ca-default/lib/librt.so.1 ca-tweaked/lib/librt.so.1
--- ca-default/lib/librt.so.1
+++ ca-tweaked/lib/librt.so.1
│┄ File has been modified after NT_GNU_BUILD_ID has been applied.
├── readelf --wide --notes {}
│ @@ -1,12 +1,12 @@
│
│  Displaying notes found in: .note.gnu.property
│    Owner                Data size     Description
│    GNU                  0x00000010    NT_GNU_PROPERTY_TYPE_0        Properties: x86 ISA needed: x86-64-baseline
│
│  Displaying notes found in: .note.gnu.build-id
│    Owner                Data size     Description
│ -  GNU                  0x00000014    NT_GNU_BUILD_ID (unique build ID bitstring)         Build ID: 99f5469d20ff97ca606870565f7804f786725ed2
│ +  GNU                  0x00000014    NT_GNU_BUILD_ID (unique build ID bitstring)         Build ID: f00a9c4a6154d73e2c955d821a8c573a67156fbf
│
│  Displaying notes found in: .note.ABI-tag
│    Owner                Data size     Description
│    GNU                  0x00000010    NT_GNU_ABI_TAG (ABI version tag)            OS: Linux, ABI: 2.6.32
```

If we compare debug info:

```
$ nix build --out-link ca-default --impure --expr 'with import ./. { config = { contentAddressedByDefault = true; }; }; glibc.debug'
$ nix build --out-link ca-tweaked --impure --expr 'with import ./. { config = { contentAddressedByDefault = true; }; }; (glibc.overrideAttrs (oa: { UNUSED = "42";  })).debug'

$ diffoscope ca-default-debug/lib/debug/librt.so.1 ca-tweaked-debug/lib/debug/librt.so.1
--- ca-default-debug/lib/debug/librt.so.1
+++ ca-tweaked-debug/lib/debug/librt.so.1
│┄ symlink
@@ -1 +1 @@
-destination: .build-id/99/f5469d20ff97ca606870565f7804f786725ed2.debug
+destination: .build-id/f0/0a9c4a6154d73e2c955d821a8c573a67156fbf.debug

$ diffoscope ca-default-debug/lib/debug/.build-id/99/f5469d20ff97ca606870565f7804f786725ed2.debug ca-tweaked-debug/lib/debug/.build-id/f0/0a9c4a6154d73e2c955d821a8c573a67156fbf.debug
--- ca-default-debug/lib/debug/.build-id/99/f5469d20ff97ca606870565f7804f786725ed2.debug
+++ ca-tweaked-debug/lib/debug/.build-id/f0/0a9c4a6154d73e2c955d821a8c573a67156fbf.debug
...
│ -  [   f5d]  GNU C11 8.3.0 -mtune=generic -march=x86-64 -g -ggdb -O2 -std=gnu11 -fno-strict-overflow -fgnu89-inline -fmerge-all-constants -frounding-math -fstack-protector-strong -fno-common -fmath-errno -fPIC -fcf-protection=full -fexceptions -fasynchronous-unwind-tables -frandom-seed=0glmzz47d1
│ +  [   ccd]  GNU C11 8.3.0 -mtune=generic -march=x86-64 -g -ggdb -O2 -std=gnu11 -fno-strict-overflow -fgnu89-inline -fmerge-all-constants -frounding-math -fstack-protector-strong -fno-common -fmath-errno -fPIC -fcf-protection=full -fexceptions -fasynchronous-unwind-tables -frandom-seed=fygjilgk60
```

Here we see that `gcc` uses different random seeds. It causes different symbol order in the binary.

I think this unexpected `-frandom-seed` comes from `pkgs/build-support/setup-hooks/reproducible-builds.sh`:

```
# Use the last part of the out path as hash input for the build.
# This should ensure that it is deterministic across rebuilds of the same
# derivation and not easily collide with other builds.
# We also truncate the hash so that it cannot cause reference cycles.
NIX_CFLAGS_COMPILE="${NIX_CFLAGS_COMPILE:-} -frandom-seed=$(
    outbase="${out##*/}"
    randomseed="${outbase:0:10}"
    echo $randomseed
)"
export NIX_CFLAGS_COMPILE
```

I would say it would be safer to set `-frandom-seed=` to a constant, like ${pname}-${version} if it exists. Or even set it universally to a specific constant like `-frandom-seed=not-that-random`
