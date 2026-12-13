From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] geos, arrow-cpp, netcdf, R and 3 more: enable strictDeps, fix shebangs and inputs
Date: Sun, 13 Dec 2026 20:26:17 +0000
Message-ID: <602001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602001
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds bashNonInteractive to buildInputs of geos (bin/geos-config), netcdf (bin/nc-config) and python3Packages.pyspark (the Spark scripts), because patchShebangs rewrites the shebangs of installed scripts using only host inputs (buildInputs).  Adds texinfo and texlive to nativeBuildInputs of R, because strictDeps puts only nativeBuildInputs on PATH and makeinfo and texi2dvi build the info and PDF manuals.  Enables strictDeps for arrow-cpp, python3Packages.shiboken6-generator and python3Packages.shiboken6; the shiboken6 packages pass `--qtpaths` to setup.py, which otherwise looks for qtpaths6 on PATH.  Built on x86_64-linux, aarch64-linux and aarch64-darwin.  Related: #205690.

Packages: geos, arrow-cpp, netcdf, python3Packages.pyspark, python3Packages.shiboken6-generator, python3Packages.shiboken6, R.

Build evidence: tree 478c8314389e plus the diffs of this series, each output compared with the cached build of 478c8314389e (files, references, shebangs), in runner-sandbox runs 49025101777 <https://github.com/yzhou216/runner-sandbox/actions/runs/49025101777> and 49093899275 <https://github.com/yzhou216/runner-sandbox/actions/runs/49093899275>.  This branch is on staging 2f96f4c08df8.

- x86_64-linux: R, arrow-cpp, gdal, geos, netcdf, python3Packages.netcdf4, python3Packages.pyarrow, python3Packages.pyside6, python3Packages.pyspark, python3Packages.shiboken6, python3Packages.shiboken6-generator, rPackages.data_table.
- aarch64-linux: R, arrow-cpp, gdal, geos, netcdf, python3Packages.netcdf4, python3Packages.pyarrow, python3Packages.pyside6, python3Packages.pyspark, python3Packages.shiboken6, python3Packages.shiboken6-generator, rPackages.data_table.
- aarch64-darwin: R, arrow-cpp, gdal, geos, netcdf, python3Packages.netcdf4, python3Packages.pyarrow, python3Packages.pyside6, python3Packages.pyspark, python3Packages.shiboken6, python3Packages.shiboken6-generator, rPackages.data_table.
- Verdicts: 21 same, 12 intended, 3 ok (rows are attr and system pairs).
- geos: bin/geos-config shebang now points at the store bash instead of /bin/sh.
- netcdf: bin/nc-config shebang now points at the store bash.
- python3Packages.pyspark: 25 `/usr/bin/env bash` shebangs in bin, pyspark/bin and pyspark/sbin now point at the store bash.
- R: the manuals are now built (lib/R/doc/manual HTML and PDF, share/info, grid vignettes), and texinfo becomes a run-time reference through R_TEXI2DVICMD in etc/Renviron.
- arrow-cpp (ok): only the share/gdb/auto-load directory, named after the output's own store path, differs.
- python3Packages.pyside6 was rebuilt alone on x86_64-linux and aarch64-linux in run 49093899275.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602001
base-commit: 2f96f4c08df8b39f8d10b88752c500576f8496cc
