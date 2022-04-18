From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS invalid module options?
Date: Mon, 18 Apr 2022 12:45:11 +0000
Message-ID: <169194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169194
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Best I can really give is the log below, with ``--show-trace``.

### Expected behavior
Not this.

### Additional context
Building  #168826
```console
building '/nix/store/qkbkfyrdjf1ab58ar5xg483mzd3b5bl4-source.drv'...
patching script interpreter paths in /nix/store/6p1m27ihm74i5ahi5ciqclhq713p95j9-iana-etc-20211124
checking for references to /build/ in /nix/store/6p1m27ihm74i5ahi5ciqclhq713p95j9-iana-etc-20211124...
building '/nix/store/w0yrihv9k6yq1cfjljcqszhhjxz824mr-setuptools-setup-hook.drv'...
building '/nix/store/mwdfv48vb5r5z6dgsaf53vv3y2wrnyy5-string-hosts.drv'...
source root is source
building '/nix/store/ks88w61905wfh817a17xkpj7sdzlq6lr-sudo.pam.drv'...
error: attribute 'stdenv' missing

       at /nix/store/k1lysncwsapyws05i94rzm8yvsw7bhhi-nixos/modules/services/system/nscd.nix:38:22:

           37|         type = types.package;
           38|         default = if pkgs.stdenv.hostPlatform.libc == "glibc"
             |                      ^
           39|           then pkgs.stdenv.cc.libc.bin

       … while evaluating the attribute 'default'

       at /nix/store/k1lysncwsapyws05i94rzm8yvsw7bhhi-nixos/modules/services/system/nscd.nix:38:9:

           37|         type = types.package;
           38|         default = if pkgs.stdenv.hostPlatform.libc == "glibc"
             |         ^
           39|           then pkgs.stdenv.cc.libc.bin

       … while evaluating 'isDerivation'

       at /nix/store/r40kv5ppdkqkgalimszl7hsvhz8csq1c-lib/attrsets.nix:427:18:

          426|   */
          427|   isDerivation = x: x.type or null == "derivation";
             |                  ^
          428|

       … from call site

       at /nix/store/r40kv5ppdkqkgalimszl7hsvhz8csq1c-lib/options.nix:256:8:

          255|   scrubOptionValue = x:
          256|     if isDerivation x then
             |        ^
          257|       { type = "derivation"; drvPath = x.name; outPath = x.name; name = x.name; }

       … while evaluating 'scrubOptionValue'

       at /nix/store/r40kv5ppdkqkgalimszl7hsvhz8csq1c-lib/options.nix:255:22:

          254|   */
          255|   scrubOptionValue = x:
             |                      ^
          256|     if isDerivation x then

       … from call site

       at /nix/store/r40kv5ppdkqkgalimszl7hsvhz8csq1c-lib/options.nix:235:54:

          234|         // optionalAttrs (opt ? example) { example = scrubOptionValue opt.example; }
          235|         // optionalAttrs (opt ? default) { default = scrubOptionValue opt.default; }
             |                                                      ^
          236|         // optionalAttrs (opt ? defaultText) { default = opt.defaultText; }

       … while evaluating the attribute 'default'

       at /nix/store/r40kv5ppdkqkgalimszl7hsvhz8csq1c-lib/options.nix:235:44:

          234|         // optionalAttrs (opt ? example) { example = scrubOptionValue opt.example; }
          235|         // optionalAttrs (opt ? default) { default = scrubOptionValue opt.default; }
             |                                            ^
          236|         // optionalAttrs (opt ? defaultText) { default = opt.defaultText; }

       … while evaluating 'isDerivation'

       at /nix/store/r40kv5ppdkqkgalimszl7hsvhz8csq1c-lib/attrsets.nix:427:18:

          426|   */
          427|   isDerivation = x: x.type or null == "derivation";
             |                  ^
          428|

       … from call site

       at /nix/store/k1lysncwsapyws05i94rzm8yvsw7bhhi-nixos/lib/make-options-doc/default.nix:42:8:

           41|   substSpecial = x:
           42|     if lib.isDerivation x then { _type = "derivation"; name = x.name; }
             |        ^
           43|     else if builtins.isAttrs x then lib.mapAttrs (name: substSpecial) x

       … while evaluating 'substSpecial'

       at /nix/store/k1lysncwsapyws05i94rzm8yvsw7bhhi-nixos/lib/make-options-doc/default.nix:41:18:

           40|   # effect, since _type is already used by the module system.
           41|   substSpecial = x:
             |                  ^
           42|     if lib.isDerivation x then { _type = "derivation"; name = x.name; }

       … from call site

       at /nix/store/k1lysncwsapyws05i94rzm8yvsw7bhhi-nixos/lib/make-options-doc/default.nix:51:54:

patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
           50|     // lib.optionalAttrs (opt ? example) { example = substSpecial opt.example; }
           51|     // lib.optionalAttrs (opt ? default) { default = substSpecial opt.default; }
             |                                                      ^
           52|     // lib.optionalAttrs (opt ? type) { type = substSpecial opt.type; }
no Makefile, doing nothing
installing
Cacheable portion of option doc build failed.
Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.

Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.

builder for '/nix/store/yg7ydbav2fkh2jkp6giihpj6rhr3zhx3-lazy-options.json.drv' failed with exit code 1
building '/nix/store/52a7vfk08zar0bqjabpnl469nr1vwgd1-hosts.drv'...
cannot build derivation '/nix/store/771v2859m5w69bif7r3r8m8xidbrsi2l-options.json.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dvkhwywq96cabw0arm9bzcd6n2b5zgds-options.xml.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fs2qzi4apda1xj0vz69d1kpiy1rcfbgd-options-docbook.xml.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xw56vhyjfqfpax8piq7n362w0bjr7hrl-generated-docbook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7z67h3bgm26a0g20vshlwnrh8y3i7qc5-nixos-manual-combined.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6akbxliywklxcjkv1ncp95hw4dfwk0gg-nixos-manpages.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/50d55ldn7478jzdnxl3l615r72z8c7xh-nixos-manual-html.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xg70k3cxm3rxy2x8lid9sablicpfsbn5-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5jpksfczy9pzz5536v7k387wnifk6cnr-nixos-system-nixos-22.05pre-git.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6sp9wccikzdahzn87209lb24jil3dcg1-ext4-fs.img.zst-riscv64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cj4qlr2bwpgchsanp3w7idhql5j68bn4-nixos-sd-image-22.05pre-git-riscv64-linux-visionfive.img-riscv64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cj4qlr2bwpgchsanp3w7idhql5j68bn4-nixos-sd-image-22.05pre-git-riscv64-linux-visionfive.img-riscv64-unknown-linux-gnu.drv' failed
```

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.20, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.337100.7b38b03d76a, home-manager-21.11"`
 - channels(mado): `"home-manager-21.11, nixos-21.11.337100.7b38b03d76a, nixos-unstable-22.05pre369988.1ffba9f2f68"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169194
