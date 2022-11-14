From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cups-kyodialog: 8.1601 -> 9.2-20220928
Date: Mon, 14 Nov 2022 21:56:23 +0000
Message-ID: <201248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201248
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

  * Rename `cups-kyodialog3` -> `cups-kyodialog`
  * Update from 8.1601 (2016) to 9.2 (2022) with support for more and recent printer models (170 vs. 373 PPD files)
  * Make Qt GUI optional to reduce closure size, Qt4 -> Qt5
  * Avoid full paths to kyodialog filters in PPD files. A PPD file is copied to /etc/cups/ppd/ for each configured printer and is not updated when the cups-kyodialog package is updated, thus, potentially creating dangling references to /nix/store or invoking the old version of the cups filters.

The GUI starts, but I could not get it to write to the printer PPD/config. But I also believe it is not actually necessary, since everything can be properly configured through the CUPS web GUI or `system-config-printer`. 

Tested with a Kyocera TASKalfa 5053ci.

Compared to the previous version of the pkg, all PPDs have changed but none were removed. Only new PPDs were added.

###### Question

- [ ] What should be the default paper size?
    `region = "Global"` (a misnomer) is Letter, while `region = "EU"` (also a misnomer) is A4. (This can be seen when diffing the 2 .deb files, which are exactly the same but the default page size in the PPD files)
- [ ] Maybe also noteworthy: the CUPS filter programs kyofilter_{,pdf_,ras_}H contain an old version of openssl (OpenSSL 1.0.1f 6 Jan 2014; from this [Ubuntu deb](http://ch.archive.ubuntu.com/ubuntu/pool/main/o/openssl/libssl-dev_1.0.1f-1ubuntu2_amd64.deb)) and an old version of curl (looks manually compiled, full curl 7.55.0-DEV, incl. telnet, imap, ftp, etc.). Both are statically linked. They are used for sending telemetry with e.g. the number of pages printed and similar properties (but not user name or other personal identifyable information) to Google Analytics. This is properly documented in the README, I just wanted to mention it. The functionality is configurable with a file and if the file is not found, no report is sent to GA. *This is the case for NixOS.* Nix without -OS might be different if one has the config file present under `/usr/share/kyocera/%s/Settings` and it enables GA reports.
- [ ] This package contains (newer versions of) PPDs that are also also provided by `cups-kyocera-ecosys-m2x35-40-p2x35-40dnw` and `cups-kyocera-ecosys-m552x-p502x` (2016). The PPDs are different. In particular the old PPDs do not seem to require a cups-filter. So maybe the old drivers should be kept, but they may conflict with this pkg.

```console
$ ls --literal -1 $(NIXPKGS_ALLOW_UNFREE=1 nix-build -A cups-kyocera-ecosys-m2x35-40-p2x35-40dnw --no-out-link)/share/cups/model/Kyocera/
Kyocera ECOSYS M2040dn.PPD
Kyocera ECOSYS M2135dn.PPD
Kyocera ECOSYS M2540dn.PPD
Kyocera ECOSYS M2540dw.PPD
Kyocera ECOSYS M2635dn.PPD
Kyocera ECOSYS M2635dw.PPD
Kyocera ECOSYS M2640idw.PPD
Kyocera ECOSYS M2735dw.PPD
Kyocera ECOSYS P2040dn.PPD
Kyocera ECOSYS P2040dw.PPD
Kyocera ECOSYS P2235dn.PPD
Kyocera ECOSYS P2235dw.PPD
```

```console
$ ls --literal -1 $(NIXPKGS_ALLOW_UNFREE=1 nix-build -A cups-kyocera-ecosys-m552x-p502x --no-out-link)/share/cups/model/Kyocera/
Kyocera ECOSYS M5521cdn.PPD
Kyocera ECOSYS M5521cdw.PPD
Kyocera ECOSYS M5526cdn.PPD
Kyocera ECOSYS M5526cdw.PPD
Kyocera ECOSYS P5021cdn.PPD
Kyocera ECOSYS P5021cdw.PPD
Kyocera ECOSYS P5026cdn.PPD
Kyocera ECOSYS P5026cdw.PPD
```


###### Things done


- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/201248
base-commit: 2abf40d9b5bfaa49898af7b18b69a86247c29f2c
