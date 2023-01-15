From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] dtv-scan-tables: use version from linuxtv.org
Date: Sun, 15 Jan 2023 12:52:43 +0000
Message-ID: <210907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210907
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Description of changes

This pull request proposes to replace the current `dtv-scan-tables` package with a different one.

###### Some background

* `dtv-scan-tables` contains dvb transponder data (frequency etc.) that is needed by dvb software to perform a channel scan.  This data changes frequently, as tv stations are opened/closed/moved.
* To my knowledge, the "original" `dtv-scan-tables` repository is hosted by [linuxtv](https://www.linuxtv.org/wiki/index.php/Dtv-scan-tables).  [There exist many forks.](https://github.com/crazycat69/dtv-scan-tables/network/members)  [One of them is maintained by the tvheadend project.](https://github.com/tvheadend/dtv-scan-tables)
* The `tvheadend` package in Nixpkgs requires `dtv-scan-tables` to be built.  To this end, the tvheadend fork of `dtv-scan-tables` is build and pulled in as a dependency of the `tvheadend` package.  https://github.com/NixOS/nixpkgs/commit/b948496d975bc5866b0c9b73af547a86ae4307e5 introduced a new Nixpkgs top-level package `dtv-scan-tables` that is used as dependency of the `tvheadend` package;  before that commit, `dtv-scan-tables` hasn't been a Nixpkgs package of its own, instead it has been defined inside a `let .. in`-block in the `tvheadend` build recipe.

I've been using the `dtv-scan-tables` from linuxtv for many years.  I just tried the tvheadend-fork that is now packaged with Nixpkgs and it turned out that a lot of transponders and therefore channels are missing.  So, apparently, the tvheadend-fork is missing some data compared with the linuxtv version; but it is hard to really compare those versions, especially as I cannot move my dvb hardware to every place on earth and aim for all possible satellites :-)

###### Here are my observations

The following tests have been performed with a "Hauppauge WinTV HVR-5525 HD" (`Conexant CX23887/8 PCIe Broadcast Audio and Video Decoder with 3D Comb` according to `hwinfo`), located in southern Germany.  Channels were scanned with `${v4l-utils}/bin/dvbv5-scan --cc DE --get_frontend --nit --timeout-multiply 5`.

* Scanning for dvb-s channels at satellite position 19.2E (Astra) turns up 1130 channels with linuxtv, 597 channels with tvheadend.  Missing channels include many important (in my region) non-HD channels, like "kabel eins", "Das Erste", "ORF2E", "RTLZWEI", "SAT.1", "VOX", "ZDF".
* Scanning for dvb-s channels at satellite position 13.0E (Eutelsat Hotbird) turns up 1239 channels with linuxtv, 223 channels with tvheadend.  Missing channels include "MTV", "STARS.TV", several "BBC .." channels, and some more I don't recognize.
* Scanning for german dvb-t channels (`dvb-t/de-All`) from Munich Olympiaturm turns up 49 channels with linuxtv, nothing with tvheadend.

From this I conclude that the tvheadend scan tables are insufficient to discover all possible channels -- *at least in my region*.  However, I cannot claim that the linuxtv scan tables are superiour in general, as I cannot test that.  There are a lot of transponder entries in the tvheadend scan tables that are missing in the linuxtv scan tables, but e.g. in the case of german dvb-t, they are mostly outdated.

Another observation, after searching around on [Repology](https://repology.org/project/dtv-scan-tables/versions): At least [AUR](https://aur.archlinux.org/packages/dtv-scan-tables-git), [Debian Unstable](http://deb.debian.org/debian/pool/main/d/dtv-scan-tables/dtv-scan-tables_0+git20190925.6d01903-0.1.dsc), [Fedora Rawhide](https://src.fedoraproject.org/rpms/dtv-scan-tables/blob/rawhide/f/dtv-scan-tables.spec), [Gentoo](https://packages.gentoo.org/packages/media-tv/dtv-scan-tables) and [openSUSE Tumbleweed](https://build.opensuse.org/package/view_file/openSUSE:Factory/dtv-scan-tables/dtv-scan-tables.spec?expand=1) all use the linuxtv version for their `dtv-scan-tables` packages.

###### Proposed changes by this pull request

* Introduce the linuxtv-based `dtv-scan-tables` package as `pkgs.dtv-scan-tables_linuxtv`.
* Keep the previous tvheadend-based package, but rename it to `pkgs.dtv-scan-tables_tvheadend`.
* Use `{ dtv-scan-tables = dtv-scan-tables_tvheadend; }` for the `tvheadend` package.  So the `tvheadend` package may still use "its own" scan tables.
* Set `dtv-scan-tables = dtv-scan-tables_linuxtv;` in `all-packages.nix`, so that users independent of `tvheadend` use the linuxtv-based version.
* To make both packages compatible and get them in line with most other packages, the scan tables are moved from `/dvbv5` to `/share/dvbv5` (relative to the respective `$out`).  This permits to add those packages to `systemPackages` or to merge them with `buildEnv`.

Package attribute names are inspired by the rules for packages with multiple versions in https://nixos.org/manual/nixpkgs/stable/#sec-package-naming and https://nixos.org/manual/nixpkgs/stable/#sec-versioning .  Besides these changes, the pull request also polishes the existing `dtv-scan-tables` package: The build now ensures there are no stray references in the output, and `meta` descriptions are expanded a bit.

##### Informing maintainers

* Current (tvheadend-based) `dtv-scan-tables` has no maintainer, but @mweinelt introduced it with the commit mentioned above.
* `tvheadend` maintainer @simonvandel .

I'm retaining the tvheadend-based scan table package because I don't want to break `tvheadend` in any way.
Also, I can't tell if their scan tables have any advantage over the linuxtv-based ones.  If there isn't any advantage, and if `tvheadend` also works fine with linuxtv-based scan tables (i.e. finds all channels it's supposed to find), it might be better to completely replace tvheadend-based scan tables by linuxtv-based ones.

If you have the time, it would be nice if you could test `tvheadend`, especially with linuxtv-based scan tables.  If you conclude that linuxtv-based scan tables are sufficient for Nixpkgs, I can modify this pull request to completely remove the tvheadend-based package.

##### Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

##### Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- dtv-scan-tables
- dtv-scan-tables_tvheadend
- tvheadend

---
GitHub: https://github.com/NixOS/nixpkgs/pull/210907
base-commit: d06d765eeac716d8f1ca80f0935fd6fc951816ad
