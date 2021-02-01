From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boundary: init at 0.1.4
Date: Mon, 01 Feb 2021 11:57:38 +0000
Message-ID: <111151.rc567768715@nixpkgs.nixlore.dev>
In-Reply-To: <111151.rc566954839@nixpkgs.nixlore.dev>
References: <111151@nixpkgs.nixlore.dev> <111151.rc566954839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111151#discussion_r567768715
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/boundary/default.nix b/pkgs/tools/networking/boundary/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  src = fetchsrc {
> +    x86_64-linux = "14f4mc5l04ammszvcq7dv8a6pvdz13k5y6r226lqs72lfyxi5kc7";
> +    aarch64-linux = "1blzn42birpq2pbqz63ffzd0p2xcgrgmg2q6jmmabfjzmp0z7ax2";
> +    x86_64-darwin = "03w1c3p45nz1h3cf705d3n15c4rxsf1r448lcqkxaarsicxs32gw";
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" ];

`dontStrip = true;` doesn't remove any of the patchelf outputs and the stripping wasn't a problem
Also with stripping is quite a bit smaller than without

With `dontStrip = true;`
```
building '/nix/store/akj27gsbaidixgn0183620pg77aav7qi-boundary-0.1.4.drv'...
unpacking sources
Archive:  /nix/store/nxn230ymbl3xpi2vb0bblpbjia5yk490-boundary_0.1.4_linux_amd64.zip
  inflating: boundary
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qjg7swlcr9xym1kdfshb6bfhp5kks0xj-boundary-0.1.4
shrinking /nix/store/qjg7swlcr9xym1kdfshb6bfhp5kks0xj-boundary-0.1.4/bin/boundary
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patching script interpreter paths in /nix/store/qjg7swlcr9xym1kdfshb6bfhp5kks0xj-boundary-0.1.4
checking for references to /build/ in /nix/store/qjg7swlcr9xym1kdfshb6bfhp5kks0xj-boundary-0.1.4...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
/nix/store/qjg7swlcr9xym1kdfshb6bfhp5kks0xj-boundary-0.1.4
λ ls -al result/bin/
dr-xr-xr-x root root 4.0 KB Thu Jan  1 01:00:01 1970  .
.r-xr-xr-x root root  47 MB Thu Jan  1 01:00:01 1970  boundary
dr-xr-xr-x root root 4.0 KB Thu Jan  1 01:00:01 1970  ..
```

Without `dontStrip = true;`
```
λ nix-build -A boundary
this derivation will be built:
  /nix/store/xzc2f8pl8zwp4cfa2f1p4mjscdwm7ial-boundary-0.1.4.drv
building '/nix/store/xzc2f8pl8zwp4cfa2f1p4mjscdwm7ial-boundary-0.1.4.drv'...
unpacking sources
Archive:  /nix/store/nxn230ymbl3xpi2vb0bblpbjia5yk490-boundary_0.1.4_linux_amd64.zip
  inflating: boundary
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q1im5968j0bzqnbpnr740xjxjfqcpr6i-boundary-0.1.4
shrinking /nix/store/q1im5968j0bzqnbpnr740xjxjfqcpr6i-boundary-0.1.4/bin/boundary
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
strip is /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q1im5968j0bzqnbpnr740xjxjfqcpr6i-boundary-0.1.4/bin
patching script interpreter paths in /nix/store/q1im5968j0bzqnbpnr740xjxjfqcpr6i-boundary-0.1.4
checking for references to /build/ in /nix/store/q1im5968j0bzqnbpnr740xjxjfqcpr6i-boundary-0.1.4...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
/nix/store/q1im5968j0bzqnbpnr740xjxjfqcpr6i-boundary-0.1.4
λ ls -al result/bin/
dr-xr-xr-x root root 4.0 KB Thu Jan  1 01:00:01 1970  .
.r-xr-xr-x root root  39 MB Thu Jan  1 01:00:01 1970  boundary
dr-xr-xr-x root root 4.0 KB Thu Jan  1 01:00:01 1970  ..
```

---

Other `dontX` options


`dontPatchELF = true;` does remove one of the two `patchelf` lines

```
strip is /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mfw66a963hx3y8gk2k1ncp6yjgfhpm5r-boundary-0.1.4/bin
patching script interpreter paths in /nix/store/mfw66a963hx3y8gk2k1ncp6yjgfhpm5r-boundary-0.1.4
checking for references to /build/ in /nix/store/mfw66a963hx3y8gk2k1ncp6yjgfhpm5r-boundary-0.1.4...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
/nix/store/mfw66a963hx3y8gk2k1ncp6yjgfhpm5r-boundary-0.1.4
```

`dontPatchShebangs = true;` removes the `patching script interpreter paths` line

```
strip is /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0gm3r0h3a4nqfxfdz81nj6bb01b7nz4f-boundary-0.1.4/bin
checking for references to /build/ in /nix/store/0gm3r0h3a4nqfxfdz81nj6bb01b7nz4f-boundary-0.1.4...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
/nix/store/0gm3r0h3a4nqfxfdz81nj6bb01b7nz4f-boundary-0.1.4
```

Also `dontConfigure = true;` and `dontBuild = true;` worked
