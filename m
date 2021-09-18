From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] lib: Add attrsets.mainProgram
Date: Sat, 18 Sep 2021 12:55:06 +0000
Message-ID: <138418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138418
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Writing `"${pkgs.something}/bin/something"` is a common idiom, both in `nixpkgs` itself and Nix users' configuration.
That idiom is brittle, as it will break if the binary is renamed ~~or the package is made multi-output~~.

Using instead `lib.mainProgram pkgs.something` avoids both of those issues, and avoids implementing ad-hoc solutions
everywhere, while often being shorter.

As an example, `node-packages` is simplified and made more uniform; prior to the change, `PUPEETER_EXECUTABLE_PATH`
was defined in several different — but equivalent — ways using `.outPath` or not; using `lib.mainProgram` is
equivalent to both of those and less brittle.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- ~~For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))~~
- ~~Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~~
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- ~~Tested execution of all binary files (usually in `./result/bin/`)~~
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - ~~(Package updates) Added a release notes entry if the change is major or breaking~~
  - ~~(Module updates) Added a release notes entry if the change is significant~~
  - ~~(Module addition) Added a release notes entry if adding a new NixOS module~~
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138418
base-commit: e3b5143614b6242b65f09b71850e1807126e2f33
