From: "umeat" <umeat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: displaylink / evdi build broken
Date: Tue, 08 Nov 2022 01:48:53 +0000
Message-ID: <200124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200124
X-GitHub-Login: umeat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
`services.xserver.videoDrivers = [ "modesetting" "displaylink" ];`

### Build log
```
...
make[3]: *** [/nix/store/9si6d01y28kzj3g3gbpfdx4wsk66v8rq-linux-6.0.6-dev/lib/modules/6.0.6/source/scripts/Makefile.build:249: /tmp/nix-build-evdi-1.12.0.drv-0/source/module/evdi_painter.o] Error 1
make[2]: *** [/nix/store/9si6d01y28kzj3g3gbpfdx4wsk66v8rq-linux-6.0.6-dev/lib/modules/6.0.6/source/Makefile:1852: /tmp/nix-build-evdi-1.12.0.drv-0/source/module] Error 2
make[2]: Leaving directory '/nix/store/9si6d01y28kzj3g3gbpfdx4wsk66v8rq-linux-6.0.6-dev/lib/modules/6.0.6/build'
make[1]: *** [Makefile:81: module] Error 2
make[1]: Leaving directory '/tmp/nix-build-evdi-1.12.0.drv-0/source/module'
make: *** [Makefile:8: all] Error 2
error: builder for '/nix/store/nlrk3sf2yjdns2xs71z5nf5c7yfj253z-evdi-1.12.0.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/wda9jvbsxhya04328klywfbvsqiswi0z-displaylink-5.6.1-59.184.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h8ild7yyr32lkgxvlw21gq11710lq9y2-kernel-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9vcqxgl86bvl6djqvgpz12lgr72vs84a-linux-6.0.6-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lw459505n3q1pkix438bhb6z1zgw5ars-nixos-system-nosleep-22.11pre423979.3bacde6273b.drv' failed to build
```
### Notify maintainers

@abbradar
@peterhoeg
@eyJhb

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.6, NixOS, 22.11 (Raccoon), 22.11pre423979.3bacde6273b`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200124
