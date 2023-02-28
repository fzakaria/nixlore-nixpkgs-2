From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] frogatto: unstable-2020-12-04 -> unstable-2023-02-27
Date: Tue, 28 Feb 2023 21:38:25 +0000
Message-ID: <218887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218887
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Replaces #218678. This PR makes it build. The game still doesn't start for me on Wayland/Sway:
```
CRITICAL: DisplayDeviceOGL.cpp:136 ASSERTION FAILED: Could not initialise GLEW: Unknown error

CRITICAL:
---
CRITICAL: stack trace:
CRITICAL:   /nix/store/3vn3h29p4rsl3ryxzl6d3f9q132ifj08-frogatto-unstable-2023-02-27/bin/.frogatto-wrapped : KRE::DisplayDeviceOpenGL::init(int, int)+0xefb
CRITICAL:   /nix/store/3vn3h29p4rsl3ryxzl6d3f9q132ifj08-frogatto-unstable-2023-02-27/bin/.frogatto-wrapped : KRE::SDLWindow::createWindow()+0x138a
CRITICAL:   /nix/store/3vn3h29p4rsl3ryxzl6d3f9q132ifj08-frogatto-unstable-2023-02-27/bin/.frogatto-wrapped : KRE::WindowManager::createWindow(std::shared_ptr<KRE::Window>)+0x1a
CRITICAL:   /nix/store/3vn3h29p4rsl3ryxzl6d3f9q132ifj08-frogatto-unstable-2023-02-27/bin/.frogatto-wrapped : main()+0x1e10
CRITICAL:   /nix/store/76l4v99sk83ylfwkz8wmwrm4s8h73rhd-glibc-2.35-224/lib/libc.so.6 : ()+0x2924e
CRITICAL:   /nix/store/76l4v99sk83ylfwkz8wmwrm4s8h73rhd-glibc-2.35-224/lib/libc.so.6 : __libc_start_main()+0x89
CRITICAL:   /nix/store/3vn3h29p4rsl3ryxzl6d3f9q132ifj08-frogatto-unstable-2023-02-27/bin/.frogatto-wrapped : _start()+0x25
```
Does it work for anyone on X11?

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218887
base-commit: 2b554db6c0cc0b8f26db0d316dd925e8b94fc28b
