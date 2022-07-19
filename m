From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] home-assistant: fix packageOverrides ordering
Date: Tue, 19 Jul 2022 16:51:51 +0000
Message-ID: <182112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182112
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

While trying to patch the home assistant frontend, I noticed that the `packageOverrides` option of the Home Assistant package doesn't seem to be working as intended. This is what I am trying to do:
```nix
pkgs.home-assistant.override {
  packageOverrides = self: super: {
    home-assistant-frontend = super.home-assistant-frontend.overridePythonAttrs (oldAttrs: {
      postInstall = ''
        ${oldAttrs.postInstall or ""}
        pushd $out/lib/python3.9/site-packages/hass_frontend
        # Patch something
        popd
      '';
    });
  };
}
```
Currently, this has no effect because custom overrides seem to be evaluated *before* the default ones from the package, contrary to the documentation:

https://github.com/NixOS/nixpkgs/blob/d27ce14ac826bae79a21d1c0f9f94247a7a388df/pkgs/servers/home-assistant/default.nix#L21-L24

This PR should fix this.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/182112
base-commit: 2543ab976c892bbdc5afe5bc05fbdbdce264803d
