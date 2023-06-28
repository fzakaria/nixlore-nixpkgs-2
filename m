From: "MonsieurV" <MonsieurV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: logcheck
Date: Wed, 28 Jun 2023 17:28:34 +0000
Message-ID: <240383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240383
X-GitHub-Login: MonsieurV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. build logcheck on NixOS 23.05

For eg. with:
```nix
services.logcheck = {
    enable = true;
    timeOfDay = "4";
    level = "server";
    mailTo = "<mail>";
  };
```
### Build log
```
  /nix/store/a40vmawr7wlxy5a2qwq7g8q0hkxxlnhi-cron-4.1.drv
  /nix/store/a9c5aw05ihjywjkwl3v6f7kbcm8imdwr-system-path.drv
  /nix/store/qxjh1v98yn128gkld49fa8wdd7yj0zda-logcheck-default-rules.drv
  /nix/store/ay5zwx58wrj4lk5634zbf3k6fxh8fmgf-logcheck-rules-dir.drv
  /nix/store/h8wayfm5gc4p5h6z15wkz8vvdhdb8n5f-system-crontab.drv
  /nix/store/05a32z8xyfh1khrmz9m66whrr4cmk735-crontabs.drv
  /nix/store/hig1yzc9bywasgglyagrlj7618kmrgpc-dbus-1.drv
  /nix/store/ddrrs5m0ngjmzmfzrb08ivdh3vpk48si-X-Restart-Triggers.drv
  /nix/store/34c6ifxdxgij1y63pfh5ybzxn1c7gm1p-unit-dbus.service.drv
  /nix/store/39hm68kxaxv7kri3vd8bp1yjab3m7wbz-ensure-all-wrappers-paths-exist.drv
  /nix/store/5pvban11dl916wjjc3ml2g4zmwrlhnw4-unit-systemd-fsck-.service.drv
  /nix/store/a313b11d341s76hnh5b8fp020pclwmvk-unit-dbus.service.drv
  /nix/store/fkyjrs7va4j4fzgv1gp1mwwrn4hlxv8n-unit-cron.service.drv
  /nix/store/g8rr8hirxkz3jd7ni42zg6cw4n2kcnzd-system-units.drv
  /nix/store/gn5vhmdkwpr5s10716z9k03vbbpcc7dy-user-units.drv
  /nix/store/m76hchjn9zmvxp680spwksbd0nggkc48-etc.drv
  /nix/store/fg91y70939f4mrzqjy4igd5mbkisnvsc-nixos-system--23.05.1375.9790f3242da.drv
building '/nix/store/a40vmawr7wlxy5a2qwq7g8q0hkxxlnhi-cron-4.1.drv'...
building '/nix/store/qxjh1v98yn128gkld49fa8wdd7yj0zda-logcheck-default-rules.drv'...
unpacking sources
unpacking source archive /nix/store/vbbz46rch40hgx610xj2l7ajwwfx32ax-cron_4.1.shar
x - README
x - CHANGES
x - FEATURES
x - INSTALL
x - CONVERSION
x - THANKS
x - MAIL
x - bitstring.3
x - crontab.5
x - crontab.1
x - cron.8
x - putman.sh
x - Makefile
x - bitstring.h
x - cron.h
x - config.h
x - pathnames.h
x - externs.h
x - macros.h
x - structs.h
x - funcs.h
x - globals.h
x - cron.c
x - crontab.c
x - database.c
x - do_command.c
x - entry.c
x - env.c
x - job.c
x - user.c
x - popen.c
x - misc.c
x - pw_dup.c
source root is cron
rm: cannot remove '/nix/store/3qhgaxrnhpvi6xipkc5pzw4lb1dclxs8-logcheck-default-rules/logcheck.logfiles.d/syslog.logfiles': Permission denied
rm: cannot remove '/nix/store/3qhgaxrnhpvi6xipkc5pzw4lb1dclxs8-logcheck-default-rules/logcheck.logfiles.d/journal.logfiles': Permission denied
error: builder for '/nix/store/qxjh1v98yn128gkld49fa8wdd7yj0zda-logcheck-default-rules.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/ay5zwx58wrj4lk5634zbf3k6fxh8fmgf-logcheck-rules-dir.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h8wayfm5gc4p5h6z15wkz8vvdhdb8n5f-system-crontab.drv' failed to build
error: 1 dependencies of derivation '/nix/store/05a32z8xyfh1khrmz9m66whrr4cmk735-crontabs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m76hchjn9zmvxp680spwksbd0nggkc48-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fg91y70939f4mrzqjy4igd5mbkisnvsc-nixos-system--23.05.1375.9790f3242da.drv' failed to build
```
### Notify maintainers

@bluescreen303

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.1375.9790f3242da`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(yoan): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240383
