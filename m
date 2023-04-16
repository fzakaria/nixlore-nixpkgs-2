From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clipmon: init at unstable-2022-08-28
Date: Sun, 16 Apr 2023 10:32:59 +0000
Message-ID: <226444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226444
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Description of changes
Under Wayland, an application itself is responsible for "serving" the current clipboard contents. As soon as that happens, `clipmon` claims the clipboard and copies the contents from the application[1].

As a result, clipboard contents are still available after closing the application where something was copied from.

Additionally, I implemented a small VM test to check the behavior when using Sway like this:

* Open a terminal and write something to the clipboard using `wl-copy -f`. That way the clipboard is held by a sub-process of the terminal (which simulates a Ctrl-Shift-C in `foot`, not using `-f` would cause `wl-copy` to fork itself to keep the contents after closing the terminal which wouldn't happen when copying by e.g. mouse).
* Ensure in a second terminal that the clipboard contents can be accessed.
* Close both terminals. Without `clipmon`, the selection would be lost now.
* Open another terminal and run `wl-paste` to ensure that the selection still exists (because of `clipmon`).

[1] https://git.sr.ht/~whynothugo/clipmon#design

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/226444
base-commit: b565bad140210ea39c8531c63bdaee9305c61ebd
