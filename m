From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] openssh, mbedtls, p11-kit, pcsclite and 4 more: fix shebangs and enable strictDeps
Date: Sun, 13 Dec 2026 20:23:14 +0000
Message-ID: <602000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602000
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds bashNonInteractive or perl to buildInputs of openssh (bin/ssh-copy-id), mbedtls (bin/key_ladder_demo.sh), p11-kit, pcsclite, rdma-core, elfutils (bin/eu-make-debug-archive) and jemalloc (bin/jeprof), because patchShebangs rewrites the shebangs of installed scripts using only host inputs (buildInputs).  rdma-core also gets python3 for bin/rdma_topo, which moves to the scripts output so that python3 stays out of the closure of out.  Enables strictDeps and structuredAttrs for gnupth and patches bin/pth-config with `patchShebangs --build`, because it runs on the build platform.  Built on x86_64-linux and aarch64-linux.  Related: #205690.

Packages: openssh, mbedtls, p11-kit, pcsclite, rdma-core, elfutils, gnupth, jemalloc.

Build evidence: tree 478c8314389e plus the diffs of this series, each output compared with the cached build of 478c8314389e (files, references, shebangs), in runner-sandbox run 49025101777 <https://github.com/yzhou216/runner-sandbox/actions/runs/49025101777>.  This branch is on staging 2f96f4c08df8.  Since 478c8314389e, staging changed elfutils 0.195 to 0.196, pcsclite 2.5.3 to 2.5.4 and rdma-core 65.0 to 66.0; the series hunks apply without conflict.

- x86_64-linux: elfutils, gnupth, gpgme, jemalloc, mbedtls, mbedtls_4, openmpi, openssh, openssh_gssapi, openssh_hpn, p11-kit, pcsclite, rdma-core, rust-jemalloc-sys; not built: obs-studio.
- aarch64-linux: elfutils, gnupth, gpgme, jemalloc, mbedtls, mbedtls_4, openmpi, openssh, openssh_gssapi, openssh_hpn, p11-kit, pcsclite, rdma-core, rust-jemalloc-sys; not built: obs-studio.
- aarch64-darwin: gnupth, gpgme, mbedtls, mbedtls_4, openssh, openssh_gssapi, openssh_hpn, p11-kit, pcsclite; not available: rdma-core, elfutils; not built: obs-studio, openmpi, jemalloc, rust-jemalloc-sys.
- Verdicts: 8 same, 29 intended, 0 ok (rows are attr and system pairs).
- elfutils: bin/eu-make-debug-archive shebang now points at the store bash.
- jemalloc, rust-jemalloc-sys: bin/jeprof shebang now points at the store perl instead of /usr/bin/env perl.
- mbedtls, mbedtls_4: bin/key_ladder_demo.sh shebang now points at the store bash.
- openssh, openssh_hpn, openssh_gssapi: bin/ssh-copy-id shebang now points at the store bash.
- p11-kit: libexec/p11-kit/trust-extract-compat shebang now points at the store bash.
- pcsclite: share/doc/pcsc-lite/setup_spy.sh shebang now points at the store bash.
- rdma-core: 13 sh and bash shebangs now point at the store bash; bin/rdma_topo moves from out to the scripts output, with a store python3 shebang.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/602000
base-commit: 2f96f4c08df8b39f8d10b88752c500576f8496cc
