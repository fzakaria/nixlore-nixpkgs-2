From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: 'i686-linux' with features {} is required [...] but I am a 'x86_64-linux'
Date: Thu, 18 Dec 2025 11:56:18 +0000
Message-ID: <109661.c3669932550@nixpkgs.nixlore.dev>
In-Reply-To: <109661@nixpkgs.nixlore.dev>
References: <109661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109661#issuecomment-3669932550
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experiencing the same issue but it has nothing to do with what @bbigras is describing in the later post. It also happened to me after updating my flake.lock and I get the following error:
```
error: Cannot build '/nix/store/y49mj25qjbvckdcp0w6kyiv7hpljx079-mesa-25.2.6.drv'.
       Reason: required system or feature not available
       Required system: 'i686-linux' with features {}
       Current system: 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
error: Cannot build '/nix/store/y3rhbcvhp07pv4n0k0frzrm00qnvwnz8-graphics-drivers-32bit.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/frvclsgz2vc1c70v9xi3gv135zgxmpbr-graphics-drivers-32bit
error: Cannot build '/nix/store/wz34jagdxfj046dfdviiqlca18af9x7g-steam-1.0.0.85-fhsenv-rootfs.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/g3v3m105lc47x481g8c086dgkzzfhs3v-steam-1.0.0.85-fhsenv-rootfs
error: Cannot build '/nix/store/rwkbvlc50nffxm3s59s190h6drxsgzy3-steam-run-fhsenv-rootfs.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ynid5xyfpxflhdmpbxca7nlqvw83qdgw-steam-run-fhsenv-rootfs
error: Cannot build '/nix/store/2pbq5p8v2rla829yy9nq5pbvg0wd9cps-graphics-driver.conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qm86721lxp9v9d79qcdxynvsm8spcmnn-graphics-driver.conf
error: Cannot build '/nix/store/j1hvfhz7v9fsdcpa439yy4vxvvzpy92x-steam-1.0.0.85-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zj7i6ixn0d129fvxk3yfpf1w9m0hpgz1-steam-1.0.0.85-bwrap
error: Cannot build '/nix/store/d7ancxz2k1vwjj4c0ng5jribfgfcjvh8-steam-run-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/byqv1viglj11dagyf449vhmx1qq0a9bv-steam-run-bwrap
error: Cannot build '/nix/store/w8kxh6wb4xfmnn1b4scsdkn0h1fh2rgr-steam-1.0.0.85.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jk5ashpd6lamcdk3f5x50jv4z3hq2r5l-steam-1.0.0.85
error: Cannot build '/nix/store/xs0706cl9gg5jiwijx0ad0m0i2rjnliv-tmpfiles.d.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/36bpx3gqmn3b10wzbxdpj132bkixdrvj-tmpfiles.d
error: Cannot build '/nix/store/yg8x5yxx4ixx1kwmd7rxd1bqggb4csp4-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wyr4l31r3ljjz0c28mjp57nmk4bjv3nb-etc
error: Cannot build '/nix/store/iwd0nzf5qpa59d9dcfddgm907hr8gvpc-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1mgvk053jsx2bfk9ah2p4ibr3d4q0zjv-system-path
error: Cannot build '/nix/store/v9rghhv85skmh3wdn9hkrp78869v5c8x-nixos-system-hp-25.11.20251218.a1cab1a.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pyyzw4jyi3qmfajqnxw1x1inmyyjd0mk-nixos-system-hp-25.11.20251218.a1cab1a
```
It seems to be also related to mesa...

## Notify maintainers
@Atemu @K900 @mkg20001 @vcunat
