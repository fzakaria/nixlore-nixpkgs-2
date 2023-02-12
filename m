From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] init: Chromium headless-shell at stable (110.0.5481.77)
Date: Sun, 12 Feb 2023 23:38:57 +0000
Message-ID: <216085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216085
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Chrome's `headless-shell` is a special stripped-down version of the browser designed to be used in headless environments like servers, for purposes like testing, profiling, and taking screenshots. It's nice to use because the main `chromium` derivation is quite bulky. It can be used in place of normal Chrome with browser automation tools like [Puppeteer](https://pptr.dev/) or [chromedp](https://github.com/chromedp/chromedp).

The bulk of the work is getting the `gnFlags` correct in `headless-shell.nix`. For this I took a lot of inspiration from the [docker-headless-shell](https://github.com/chromedp/docker-headless-shell) project. The PR also has some minor refactoring in order to

* reuse the `meta` attrset by moving it to `meta.nix`
* avoid passing certain flags like `use_system_libffi` which the `headless_shell` build target doesn't recognize.

Here's the closure size difference:

```bash
> nix path-info -Sh .#chromiumHeadlessShell
/nix/store/aw777181vziiild0f84cv3pd0z718d60-chromium-headless-shell-unwrapped-110.0.5481.77      340.1M

> nix path-info -Sh .#chromium 
/nix/store/389w77yx3q31ai2y009y99bjrr7icn4k-chromium-110.0.5481.77         1.2G
```


###### Things done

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
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`) (NB I tested with a version cherry-picked onto `release-22.11`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/216085
base-commit: e16e376ee3ece686725bbf454255a5dcc9a40c7a
