From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson bug: initrd currently doesn't build, blocking channels
Date: Tue, 11 Aug 2020 11:31:55 +0000
Message-ID: <95163.c671891597@nixpkgs.nixlore.dev>
In-Reply-To: <95163@nixpkgs.nixlore.dev>
References: <95163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95163#issuecomment-671891597
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it does not replace enough of the string with `X` when canceling out the rpath:

This is what it looks like in the build directory:

```
$ strings ./src/udev/libudev.so | grep gcc
$ORIGIN/../libsystemd:$ORIGIN/../basic:$ORIGIN/../shared:/nix/store/2nkdhjdxng3ym80ds0ks8mj8qmxj3blh-systemd-245.6-lib/lib64:/nix/store/2nkdhjdxng3ym80ds0ks8mj8qmxj3blh-systemd-245.6-lib/lib:/nix/store/m0glpxhldl4j7rfzzbmj8vngb7g7dg9l-libcap-2.27-lib/lib:/nix/store/a0jxdf0wc13l4270fgq9n1f42x45pq69-openssl-1.1.1g/lib:/nix/store/10iy6zjimlfdg3g4y34pfv828nkbgp3g-kmod-27/lib:/nix/store/5nq3a165axi47y1w11c71ks4cndr9gkm-xz-5.2.5/lib:/nix/store/bsxg89rp0rc5piznkm5g7j9fv76nvsr9-linux-pam-1.3.1/lib:/nix/store/zl08ih0skhpxnny9n1ydihmssfxxw5hr-acl-2.2.53/lib:/nix/store/pbiv2l9lpfnynp6cn9d2v5cwm0ms8ncy-util-linux-2.35.2/lib:/nix/store/qavjy93r2lfv3r5vn4fi6g2wdy8zlwjc-libgcrypt-1.8.6/lib:/nix/store/arb8311fjm1dsrbsy8j7pdanwnz1qwxv-libidn2-2.3.0/lib:/nix/store/rd4vzssw890lqi73xypbfj1gamiaanps-libseccomp-2.4.3-lib/lib:/nix/store/9zv18gxlzj614hfb92m0jwilhiqa982b-lz4-1.9.2/lib:/nix/store/44qlhfg7vd9injiww9j39nmjp4jpx5vw-iptables-1.8.5/lib:/nix/store/mh78fk3x12q2a77srgkzv16h0irl8r61-glibc-2.31/lib:/nix/store/v589pqjhvxrj73g3r0xb41yr84z5pwb7-gcc-9.3.0-lib/lib
/nix/store/5366flzkjhpsbw78zmdr9c20b7zjj49m-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/crtbeginS.o
/nix/store/5366flzkjhpsbw78zmdr9c20b7zjj49m-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/crtendS.o
```
