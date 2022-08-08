From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Vulkan: 1.3.211.0 -> 1.3.216.0
Date: Mon, 08 Aug 2022 14:32:17 +0000
Message-ID: <185671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185671
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

> This SDK supports Vulkan API revision 1.3.216. The prior SDK supported Vulkan API revision 1.3.211.
> https://vulkan.lunarg.com/doc/sdk/1.3.216.0/linux/release_notes.html

1. This is from June, so we're only two months late to the party.

2. Like the previous PR, this one updates:
  - glslang
  - spirv-headers
  - spirv-toools
  - vulkan-extension-layer
  - vulkan-headers
  - vulkan-loader
  - vulkan-tools
  - vulkan-tools-lunarg
  - vulkan-validation-layers

3. The past PR triggered 5k+ rebuilds, so I preferred applying it to staging this time.

4. I've added an assertion so the spirv-tools is always in built against compatible headers.

5. Since we're using "SRI hashes", adopt [what the wiki calls the preferred way](https://nixos.wiki/wiki/Nix_Hash#Usage).

###### Things done

Tested building `vulkan-tools`, which built `vulkan-headers-1.3.216.0`, `vulkan-loader-1.3.216`, and `glslang-1.3.216`. Building `vulkan-tools-lunarg` builds `vulkan-validation-layers-1.3.216`, that builds the spirv stack. I've built `vulkan-extension-layer` and that closed the testing...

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/185671
base-commit: 4bc913e2dc8d850aae3e4a85b677526c84fd5370
