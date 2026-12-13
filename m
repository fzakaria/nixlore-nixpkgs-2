From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] networkmanager, edk2, OVMF, ocamlPackages.core_unix and 1 more: fix shebangs and buildFlags
Date: Sun, 13 Dec 2026 20:38:26 +0000
Message-ID: <602013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602013
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables strictDeps and structuredAttrs for networkmanager and adds bashNonInteractive (bash for ocamlPackages.core_unix) to buildInputs of networkmanager (nm-initrd-generator.sh, 90-nm-cloud-setup.sh), gccNGPackages.gcc-unwrapped (install-tools/mkinstalldirs) and ocamlPackages.core_unix (bin/corebuild, bin/coretop), because patchShebangs rewrites the shebangs of installed scripts using only host inputs (buildInputs).  The edk2 builder read `$buildFlags` as a scalar, which under structuredAttrs passes only the first element (OVMF-amdsev, OVMF-inteltdx and OVMF-xen set structuredAttrs); it now collects buildFlags and buildFlagsArray with `concatTo` and passes them as an array.  OVMF, OVMF-cloud-hypervisor, OVMF-inteltdx and OVMF-amdsev write each macro as one word (`-DNAME=VALUE`), because each list element now reaches build as one argument.  Built on x86_64-linux, aarch64-linux and aarch64-darwin.  Related: #205690.

Packages: networkmanager, gccNGPackages.gcc-unwrapped, ocamlPackages.core_unix, edk2, OVMF.

Build evidence: tree 478c8314389e plus the diffs of this series, each output compared with the cached build of 478c8314389e (files, references, shebangs), in runner-sandbox run 49025101777 <https://github.com/yzhou216/runner-sandbox/actions/runs/49025101777>.  This branch is on staging 2f96f4c08df8.  Since 478c8314389e, staging changed edk2 (two CVE patches added and a maintainer); the series hunks apply without conflict.

- x86_64-linux: OVMF, OVMF-cloud-hypervisor, OVMFFull, gccNGPackages.gcc-unwrapped, networkmanager, networkmanager-openconnect, ocamlPackages.core_unix.
- aarch64-linux: OVMF, OVMF-cloud-hypervisor, OVMFFull, gccNGPackages.gcc-unwrapped, networkmanager, networkmanager-openconnect, ocamlPackages.core_unix.
- aarch64-darwin: OVMF, OVMFFull, ocamlPackages.core_unix; not available: networkmanager, networkmanager-openconnect, gccNGPackages.gcc-unwrapped, OVMF-cloud-hypervisor.
- Verdicts: 12 same, 5 intended, 0 ok (rows are attr and system pairs).
- gccNGPackages.gcc-unwrapped: install-tools/mkinstalldirs shebang now points at the store bash instead of /bin/sh.
- ocamlPackages.core_unix: bin/corebuild and bin/coretop shebangs now point at the store bash-interactive instead of /bin/sh.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/602013
base-commit: 2f96f4c08df8b39f8d10b88752c500576f8496cc
