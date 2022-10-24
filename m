From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-manual fails due to missing attribute in gitit
Date: Mon, 24 Oct 2022 02:58:06 +0000
Message-ID: <197474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197474
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `nixos-manual`

### Build log
```
error: builder for '/nix/store/qk4q3qhrhspy0rrala8rmc4xn3nfvr7f-lazy-options.json.drv' failed with exit code 1;
       last 10 log lines:
       >            43|   substSpecial = x:
       >              |                  ^
       >            44|     if lib.isDerivation x then { _type = "derivation"; name = x.name; }
       >
       >        … from call site
       > Cacheable portion of option doc build failed.
       > Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.
       >
       > Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.
       >
       For full logs, run 'nix log /nix/store/qk4q3qhrhspy0rrala8rmc4xn3nfvr7f-lazy-options.json.drv'.
error: 1 dependencies of derivation '/nix/store/n4dd97x4l2dz3q9zkmansv7p78xd7n4p-options.json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/00wrnhgzb4ckshr46jf2bws3v1whd2i4-options.xml.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s6j8r4y27y7m1xwm2giq9v7cb08r1vmg-options-docbook.xml.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3mwnd4jxf8crvrd3q3y773x1h0fvm2zn-generated-docbook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w8aq01hf9wi40rqbxkx8inw9a49h3wiv-nixos-manual-combined.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sl3nmanjiywhldhsb37va112m3kd4xic-nixos-manpages.drv' failed to build
error: 1 dependencies of derivation '/nix/store/indgha838mh8xxr1kwqyv3r48gmqsdi9-nixos-manual-html.drv' failed to build
error: 1 dependencies of derivation '/nix/store/svbqj9mq3wm9nj6bhz50la0av21hbmy9-system-path.drv' failed to build
```

`lazy-options.json.drv` log:
```
error: attribute 'services' missing

       at /nix/store/iynhw6k1ayallpf22ajmpq8r5865zmz2-nixos/modules/services/misc/gitit.nix:7:9:

            6|
            7|   cfg = config.services.gitit;
             |         ^
            8|

       … while evaluating 'isDerivation'

       at /nix/store/5imrjfgxbz4pdc7m4fmmrwkbiv5lsllk-lib/attrsets.nix:427:18:

          426|   */
          427|   isDerivation = x: x.type or null == "derivation";
             |                  ^
          428|

       … from call site

       at /nix/store/5imrjfgxbz4pdc7m4fmmrwkbiv5lsllk-lib/options.nix:256:8:

          255|   scrubOptionValue = x:
          256|     if isDerivation x then
             |        ^
          257|       { type = "derivation"; drvPath = x.name; outPath = x.name; name = x.name; }

       … while evaluating 'scrubOptionValue'

       at /nix/store/5imrjfgxbz4pdc7m4fmmrwkbiv5lsllk-lib/options.nix:255:22:

          254|   */
          255|   scrubOptionValue = x:
             |                      ^
          256|     if isDerivation x then

       … from call site

       … while evaluating 'isDerivation'

       at /nix/store/5imrjfgxbz4pdc7m4fmmrwkbiv5lsllk-lib/attrsets.nix:427:18:

          426|   */
          427|   isDerivation = x: x.type or null == "derivation";
             |                  ^
          428|

       … from call site

       at /nix/store/iynhw6k1ayallpf22ajmpq8r5865zmz2-nixos/lib/make-options-doc/default.nix:44:8:

           43|   substSpecial = x:
           44|     if lib.isDerivation x then { _type = "derivation"; name = x.name; }
             |        ^
           45|     else if builtins.isAttrs x then lib.mapAttrs (name: substSpecial) x

       … while evaluating 'substSpecial'

       at /nix/store/iynhw6k1ayallpf22ajmpq8r5865zmz2-nixos/lib/make-options-doc/default.nix:43:18:

           42|   # effect, since _type is already used by the module system.
           43|   substSpecial = x:
             |                  ^
           44|     if lib.isDerivation x then { _type = "derivation"; name = x.name; }

       … from call site
Cacheable portion of option doc build failed.
Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.

Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.
```

### Additional context
Add any other context about the problem here.

### Notify maintainers
@edwtjo 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.05 (Quokka), 22.05.3737.3933d8bb912`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197474
