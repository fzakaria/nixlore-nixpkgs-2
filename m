From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] xterm, hunspell, hyphen, w3m: fix shebangs and inputs under strictDeps
Date: Sun, 13 Dec 2026 20:20:11 +0000
Message-ID: <601996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601996
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds bashNonInteractive or perl to buildInputs of xterm (bin/uxterm, bin/koi8rxterm), hunspell (bin/affixcompress and three more shell scripts, bin/ispellaff2myspell), hyphen (bin/substrings.pl) and w3m (libexec/w3m/cgi-bin/w3mdict.cgi), because patchShebangs rewrites the shebangs of installed scripts using only host inputs (buildInputs).  Also adds luit to nativeBuildInputs of xterm, because strictDeps puts only nativeBuildInputs on PATH and configure looks for luit there to record its path; luit stays in buildInputs.  Built on x86_64-linux, aarch64-linux and aarch64-darwin.  Related: #205690.

Build evidence: tree 478c8314389e plus the diffs of this series, each output compared with the cached build of 478c8314389e (files, references, shebangs), in runner-sandbox run 49025101777 <https://github.com/yzhou216/runner-sandbox/actions/runs/49025101777>.  This branch is on staging 2f96f4c08df8.  Since 478c8314389e, staging changed hunspell 1.7.5 to 1.7.6, w3m (strictDeps and structuredAttrs added) and xterm 412 to 414 (structuredAttrs added); the series hunks apply without conflict.

- x86_64-linux: hunspell, hunspell.tests.wrapper, hyphen, w3m, xterm; not built: webkitgtk_6_0.
- aarch64-linux: hunspell, hunspell.tests.wrapper, hyphen, w3m, xterm; not built: webkitgtk_6_0.
- aarch64-darwin: hunspell, hunspell.tests.wrapper, hyphen, w3m, xterm; not available: webkitgtk_6_0.
- Verdicts: 6 same, 9 intended, 0 ok (rows are attr and system pairs).
- hunspell: 4 shell scripts now point at the store bash and bin/ispellaff2myspell at the store perl.
- hyphen: bin/substrings.pl shebang now points at the store perl instead of /usr/bin/perl.
- xterm: bin/.uxterm-wrapped and bin/.koi8rxterm-wrapped shebangs now point at the store bash, and the output references luit again (configure finds it on PATH).
- w3m: the base 478c8314389e w3m does not have strictDeps (staging added it since), so its row shows only that nothing regresses; it does not exercise the w3mdict.cgi shebang.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/601996
base-commit: 2f96f4c08df8b39f8d10b88752c500576f8496cc
