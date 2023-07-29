From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libreoffice-7.5.4.1 keeps failing with unstable
Date: Sat, 29 Jul 2023 04:13:42 +0000
Message-ID: <245994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245994
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *libreoffice-7.5.4.1*

### Build log
```
error: output '/nix/store/2y0czyy26gcsqhmcvd2mlqa35f0gcl4l-libreoffice-7.5.4.1' is not allowed to refer to the following paths:
         /nix/store/0hmvklj0mbhrn8flwbcwivvkv45limhg-freetype-2.13.0-dev
         /nix/store/0rnx7rc87hwkbrhsys7mgwq4jw6pz7ma-zlib-1.2.13-dev
         /nix/store/13p48hi1bfgpwgbqqx3s6c0i126gvv96-libXinerama-1.1.5-dev
         /nix/store/1b62rr75sfz00qixad3s4s2zj0c3g8q9-libXext-1.3.5-dev
         /nix/store/2a34x9kp91dlsbg06w903cpv3r3ihxsf-kio-5.108.0-dev
         /nix/store/2xm5rq23mqbsz00g719qymq6fcnpz3cr-gtk+3-3.24.38-dev
         /nix/store/6qqnfjv51qf2xpasssjnsk55sq7072ij-libjpeg-turbo-2.1.5.1-dev
         /nix/store/7m1px7m2zvidm7w3s93qjgvpkvdzwp8c-qtbase-5.15.9-dev
         /nix/store/7y7plvhsnpb841zd0fwk2q5sp9ah2n6v-libGL-1.6.0-dev
         /nix/store/82p8xgcrb9qn01rabzh6a200yvh4kqhk-cups-2.4.6-dev
         /nix/store/99hw785dmzxllzjxi89palmmd81n1g5c-kcoreaddons-5.108.0-dev
         /nix/store/b8dz2wfxj33ivrq39ga8h0ails3qv3li-graphite2-1.3.14-dev
         /nix/store/db79xky20dvsvs5546ffpv5db70yjlxq-icu4c-73.2-dev
         /nix/store/dcwr090bqdp45z21cdzx6pngacch97mb-glib-2.76.4-dev
         /nix/store/iwnn064wbl64f9vq5gh35y06grr55633-libX11-1.8.6-dev
         /nix/store/k1rfz8y5bgnwkr0y483k4mpy7k9v8p13-libxml2-2.11.4-dev
         /nix/store/l0vnx3ik63qrlj086gq06fjmalsi5dpy-openssl-3.0.9-dev
         /nix/store/mkx285y7r04x83ya9fgrh4wrfdhqn10g-libxslt-1.1.38-dev
         /nix/store/pl74gzzdjagqybwg4srwgvg233rxg12d-expat-2.5.0-dev
         /nix/store/s8filxypfn1c32vcvq6mzxyds00cp52n-libXi-1.8.1-dev
         /nix/store/sfw83wf115jb435rbqql9apmvd2l4y2i-cairo-1.16.0-dev
         /nix/store/wyrba0f8h73cb7ik64myqphi7217fz0g-fontconfig-2.14.2-dev
         /nix/store/x2d20gpjfvjk6raf6ycyskvqh958fj5b-qtx11extras-5.15.9-dev
error: 1 dependencies of derivation '/nix/store/ki2pw9h0638zfijbfsrb40v6nf2qb2ij-libreoffice-7.5.4.1-wrapped.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sy7ljyibh9ifd7i1ri0qfb0sj7ss22v4-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d9lcxdmgr0b3x2vq4n1bzkhvnf3fkb7y-home-manager-generation.drv' failed to build
```
### Additional context

Rolling back my nix-flake to the previous version of nixpkgs makes libreoffice build properly again. I notice that when I do try and install this particular version, it tries to build the package locally onto my machine instead of fetching the binary from https://cache.nixos.org/

### Notify maintainers

@7c6f434c
@Ma27

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.38, NixOS, 23.11 (Tapir), 23.11.20230726.c9cf070`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/3j9garb3574mxikwbi6zn594j8mjd19s-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245994
