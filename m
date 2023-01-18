From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: fix on Darwin
Date: Wed, 18 Jan 2023 02:50:49 +0000
Message-ID: <211321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211321
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Summary

  vscode-lldb has been broken on Darwin due to a build-time issue:

  * on Darwin, the vscode-lldb build scripts expect $HOME to exist and be writable, #202507

  and several runtime-issues:

  * codelldb can't find its dynamic libraries (#160874)

  * lldb-server from nixpkgs doesn't work due to missing the

        "com.apple.security.cs.debugger"

    macOS codesigning entitlement, (#38624), also with the symptom that
    tccd, the macOS "Transparency, Consent, and Control" daemon, denies
    requests it receives from vscode/codium with log messages like:

          "AUTHREQ_CTX: msgID=..., function=<private>, service=kTCCServiceDeveloperTool, preflight=yes, query=1,"
          "Service kTCCServiceDeveloperTool does not allow prompting; returning denied."
          "AUTHREQ_RESULT: msgID=..., authValue=0, authReason=5, authVersion=1, error=(null),", etc.

  * lldb-server from nixpkgs may also provide a different CLI interface than codelldb expects on macOS.

  * vscode-lldb directs lldb to load rust pretty-printing scripts which need to be preserved through the build process in nixpkgs

###### Solution

* The build problem can be fixed by setting HOME="$(pwd)/home", as suggested in #202507.

* The dynamic libraries issue can be fixed by setting LD_LIBRARY_PATH while wrapping codelldb

* The permissions issue and CLI interface issue can both be fixed by using Xcode's debugserver,

      /Applications/Xcode.app/Contents/SharedFrameworks/LLDB.framework/Versions/A/Resources/debugserver

  on macOS, since it has the required entitlement and the expected interface.

* Finally, the script-loading issue can be fixed by copying the required scripts to the location that vscode-lldb expects to find them in.

###### Fixes

(I think:)

* #148946: Error failed to get reply to handshake packet on x86_64-darwin with vscode-extensions.vadimcn.vscode-lldb

* #160874: codelldb inside of vscode-lldb extension doesn't work

* #202507: vscode-extensions.vadimcn.vscode-lldb fails to build on aarch64-darwin

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211321
base-commit: 24012c772dd4bff2141e61c04ffd03d45cabad4a
