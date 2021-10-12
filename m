From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] asphd-demo: init at 0.0.1-alpha
Date: Tue, 12 Oct 2021 22:41:21 +0000
Message-ID: <141424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141424
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Tool for testing XDG portals.

###### Things done
<del>
Currently does not build for some reason.
```
/nix/store/2hyx4z7b6n886xg6zslp3al7yx2p6x84-pipewire-0.3.38-dev/include/spa-0.2/spa/utils/defs.h:31:10: fatal error: 'stdbool.h' file not found
/nix/store/2hyx4z7b6n886xg6zslp3al7yx2p6x84-pipewire-0.3.38-dev/include/spa-0.2/spa/utils/defs.h:31:10: fatal error: 'stdbool.h' file not found, err: true
```
Fixed that by passing `-I` flag with clang headers but now it tries to `#include_next` and I have no idea where else it should find `inttypes.h`. Does clang stdlib depend on gcc stdlib?
```
/nix/store/hzlf4pn19f6872yhsgkljkk0dmyq314p-clang-7.1.0-lib/lib/clang/7.1.0/include/inttypes.h:30:15: fatal error: 'inttypes.h' file not found
/nix/store/hzlf4pn19f6872yhsgkljkk0dmyq314p-clang-7.1.0-lib/lib/clang/7.1.0/include/inttypes.h:30:15: fatal error: 'inttypes.h' file not found, err: true
```
For now fixed it by adding glibc, now it fails on missing adw symbols, depends on #141299
</del>

Works now.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141424
base-commit: cb10e4ddf6d58987e2b2eb41b827984af27ee98e
