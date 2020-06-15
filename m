From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wayvnc does not build
Date: Mon, 15 Jun 2020 08:29:02 +0000
Message-ID: <90452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90452
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If I try to add the wayvnc package, it does not build:

```
uild targets in project: 2

wayvnc 0.1.2

  Subprojects
    neatvnc: NO Git program not found.

Found ninja-1.10.0 at /nix/store/4x2pzp53gqjl7ig23q46dgfz3jrcdmp8-ninja-1.10.0/bin/ninja
Using 'STRIP' from environment with value: 'strip'
Using 'STRIP' from environment with value: 'strip'
meson: enabled parallel building
building
build flags: -j8 -l8
[31/35] Compiling C object 'wayvnc@exe/src_keyboard.c.o'[Ksta/meson-generated_xdg-output-unstable-v1.c.o'1.c.o'
../src/keyboard.c: In function 'keyboard_init':
../src/keyboard.c:179:2: warning: ignoring return value of 'write', declared with attribute warn_unused_result [-Wunused-result]
  179 |  write(keymap_fd, keymap_string, keymap_len);
      |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[35/35] Linking target wayvncnc@exe/src_main.c.o'[K
FAILED: wayvnc 
gcc  -o wayvnc 'wayvnc@exe/src_main.c.o' 'wayvnc@exe/src_render.c.o' 'wayvnc@exe/src_dmabuf.c.o' 'wayvnc@exe/src_strlcpy.c.o' 'wayvnc@exe/src_shm.c.o' 'wayvnc@exe/src_screencopy.c.o' 'wayvnc@exe/src_output.c.o' 'wayvnc@exe/src_pointer.c.o' 'wayvnc@exe/src_keyboard.c.o' 'wayvnc@exe/src_seat.c.o' 'wayvnc@exe/src_smooth.c.o' 'wayvnc@exe/src_cfg.c.o' 'wayvnc@exe/src_intset.c.o' -Wl,--as-needed -Wl,--no-undefined -Wl,--start-group protocols/libclient_protos.a -lm /nix/store/lx62zck559lfigrk8qmdnllv1ds7a7n6-pixman-0.38.4/lib/libpixman-1.so /nix/store/0r7a7ipkw956vnykvxr5lvniyaqmpb79-libuv-1.38.0/lib/libuv.so -ldl /nix/store/hmjlzicwkwhz1kbisj2z36bij44h1g5k-libglvnd-1.3.1/lib/libEGL.so /nix/store/hmjlzicwkwhz1kbisj2z36bij44h1g5k-libglvnd-1.3.1/lib/libGLESv2.so /nix/store/lm6jsdmmxiivq22vc7a9i7dvkzz6xh57-wayland-1.18.0/lib/libwayland-client.so /nix/store/ia510br8k8caqci11c8i9bpmal969nkw-neatvnc-0.1.0/lib/libneatvnc.so /nix/store/s1c8zsvk926xvfd66qk31qlia84cs9d5-libxkbcommon-0.10.0/lib/libxkbcommon.so -Wl,--end-group '-Wl,-rpath,$ORIGIN/protocols:/nix/store/lm6jsdmmxiivq22vc7a9i7dvkzz6xh57-wayland-1.18.0/lib:/nix/store/lx62zck559lfigrk8qmdnllv1ds7a7n6-pixman-0.38.4/lib:/nix/store/hmjlzicwkwhz1kbisj2z36bij44h1g5k-libglvnd-1.3.1/lib:/nix/store/ia510br8k8caqci11c8i9bpmal969nkw-neatvnc-0.1.0/lib:/nix/store/s1c8zsvk926xvfd66qk31qlia84cs9d5-libxkbcommon-0.10.0/lib' -Wl,-rpath-link,/build/source/build/protocols -Wl,-rpath-link,/nix/store/lm6jsdmmxiivq22vc7a9i7dvkzz6xh57-wayland-1.18.0/lib -Wl,-rpath-link,/nix/store/lx62zck559lfigrk8qmdnllv1ds7a7n6-pixman-0.38.4/lib -Wl,-rpath-link,/nix/store/hmjlzicwkwhz1kbisj2z36bij44h1g5k-libglvnd-1.3.1/lib -Wl,-rpath-link,/nix/store/ia510br8k8caqci11c8i9bpmal969nkw-neatvnc-0.1.0/lib -Wl,-rpath-link,/nix/store/s1c8zsvk926xvfd66qk31qlia84cs9d5-libxkbcommon-0.10.0/lib
/nix/store/ivmds12g88jbjf8famgwkj36a4rrfcy6-binutils-2.31.1/bin/ld: wayvnc@exe/src_shm.c.o: in function `shm_alloc_fd':
shm.c:(.text+0xae): undefined reference to `shm_open'
/nix/store/ivmds12g88jbjf8famgwkj36a4rrfcy6-binutils-2.31.1/bin/ld: shm.c:(.text+0xf4): undefined reference to `shm_unlink'
collect2: error: ld returned 1 exit status
ninja: build stopped: subcommand failed.
builder for '/nix/store/ckwwblbsp0lzksgdr2298zqsysalf39p-wayvnc-0.1.2.drv' failed with exit code 1
```

**To Reproduce**
Steps to reproduce the behavior:
1. add wayvnc to your packages

**Notify maintainers**

@primeos  as he committed the last change.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.2, NixOS, 20.09pre229574.0a146054bdf (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(dse): `""`
 - channels(root): `"nixos-20.09pre229574.0a146054bdf"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgs.wayvnc
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90452
