From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] foomatic-db ppd files
Date: Wed, 11 Aug 2021 19:16:25 +0000
Message-ID: <133537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

OpenPrinting provides about 10,000 ppd files for printers, which currently need to be downloaded and installed manually for NixOS.  It would be nice to have them accessible as a package so they can be used declaratively (e.g. via `config.hardware.printers.ensurePrinters`).  This pull-request presents the necessary packages that generate and provide those ppd files.  In the course of doing so, it also adds a new setup hook that helps patching executable paths in pdd files.  The setup hook is also useful for other packages that generate ppd files -- this pull-request adds the new setup hook to those packages as well.  To keep everything clearly laid out, the changes are split into several commits.

###### Summary of the changes

Each of the following points is accomplished by one or more commits.  The commit messages contain more information on the changes and some reasoning on implementation details.

* New setup hook `patch-ppd-files`

  Many ppd files (from `foomatic-db*` as well as from other packages) contain calls to executables (e.g. `gs` or `perl`).  If these are called without absolute path, they work only if the command is in CUPS' PATH.  Other ppd files contain absolute paths (e.g. `/usr/bin/gs`) and require patching to work with NixOS at all.  Some packages already patch their ppd files to replace these commands with absolute paths into the nix store.  The setup hook `patch-ppd-files` tries to unify these efforts in a most robust way.

* Use `patch-ppd-files` on existing packages

  Some packages in nixpkgs patch executable paths in ppd files manually, e.g. with `sed`.  This pull requests replaces these efforts with the new setup hook `patch-ppd-files`.  Since I can't test those packages with real hardware (due to lack of printers), I decided to touch only those packages that already do patching so I can easily verify that results are the same and minimize the probability of breakage.

  Affected packages are

    * `cups-drv-rastertosag-gdi`
        * maintained by myself
        * the build recipe didn't patch paths before
        * also added gzip compression to ppd files
          (separate commit)
        * tested with real printer (see below)

    * `cups-kyocera`
        * maintained by @vanzef
        * just replaced patching logic with new setup hook
        * the ppd files are identical (up to package's hash)

    * `samsung-unified-linux-driver`
        * maintained by @jokogr
        * replaced patching logic with new setup hook
        * also added a missing executable's
          name to the patching logic

  The package `cups-kyodialog3` would also be a candidate, but it fails to build so I cannot verify the result.

* Introduce packages containing the Foomatic database

  The packages `foomatic-db` and `foomatic-db-nonfree` provide XML files containing the so-called Foomatic database, which contains structured information about all printers listed on https://openprinting.org/printers .  This database can be used to generate ppd files (see below).  Besides, these packages have about 6,300 ppd files on their own.  These ppd files are patched with the setup hook (see above).

* Introduce package `foomatic-db-engine`

  The package `foomatic-db-engine` contains a perl module and some command line scripts that can be used to query the Fooomatic database XML files.  The package will be used to extract ppd files.

* Introduce package `foomatic-db-ppds` containing all ppd files from the Foomatic database

  This package does not fetch a source file.  Instead, it uses the Foomatic database packages and the Foomatic database engine (see above) to generate all ppd files known to the database.



###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS (on `x86-64`)
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Tests with hardware (note that these tests were performed with stable NixOS releases as my access to printers is limited):

- [x] tested `foomatic-db-ppds/NEC/NEC-PinWriter_P6-necp6.ppd.gz` with printer "NEC PinWriter P5XL" (in NixOS 20.09, 21.05)
- [x] tested `foomatic-db-ppds/Xerox/Xerox-WorkCentre_7345-pxlcolor.ppd.gz` with printer "Xerox WorkCentre 7835 v1 Multifunction System" (in NIixOS 21.05)
- [x] tested `foomatic-db-ppds/Samsung/Samsung-ML-1440-gdi.ppd.gz` with printer "Samsung ML-1440" (in NixOS 21.05)
- [x] tested `foomatic-db-ppds/Samsung/Samsung-ML-371x-Postscript-Samsung.ppd.gz` with printer "Samsung ML-3710ND" (in NixOS 21.05)
- [x] tested `foomatic-db/Samsung/PS/Samsung_ML-371x_Series.ppd.gz` with printer "Samsung ML-3710ND" (in NixOS 21.05)
- [x] tested package `cups-drv-rastertosag-gdi` with printer `Philips 6050W 4-in-1` (in NixOS 20.09, 21.05)


###### Further comments

* Notifying `cups-kyocera` maintainer @vanzef and `samsung-unified-linux-driver` maintainer @jokogr:  This pull request replaces the ppd file patching code in your packages with the new `patch-ppd-files` hook.  As far as I can judge, the result is the same but you might want to test these packages or otherwise comment on the changes.  If you can spare the time, I would also appreciate a review of the pull request as a whole.

* Overview of similar packages in other distributions:  https://repology.org/projects/?search=foomatic-db

---
GitHub: https://github.com/NixOS/nixpkgs/pull/133537
base-commit: 8993cc730d11148ef59e84a8f15f94f688e1bfd1
