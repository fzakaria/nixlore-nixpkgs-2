From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox-bin: add libXtst and libXrandr to lib path
Date: Tue, 02 Nov 2021 16:25:38 +0000
Message-ID: <144259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144259
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

firefox nightly now requires libXtst.so.6
without this change firefox nightly from the mozilla overlay fails to
start

added libXrandr too since libxul.so requires it
libXrandr.so.2 => not found
libXtst.so.6 => not found

###### Motivation for this change

###### Things done
before
```
ldd result/usr/lib/firefox-bin-96.0a1/libxul.so | rg 'not found'
	libmozsandbox.so => not found
	liblgpllibs.so => not found
	libmozsqlite3.so => not found
	libmozgtk.so => not found
	libmozwayland.so => not found
	libXrandr.so.2 => not found
	libXtst.so.6 => not found
```
after
```
ldd result/usr/lib/firefox-bin-96.0a1/libxul.so  | rg not
	libmozsandbox.so => not found
	liblgpllibs.so => not found
	libmozsqlite3.so => not found
	libmozgtk.so => not found
	libmozwayland.so => not found
```
- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/144259
base-commit: a54c0d3979dd3ee1ec8d892c8d19d622008125b9
