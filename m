From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/wakeonlan: switch to systemd.link and to nixos/networking
Date: Wed, 06 Oct 2021 17:12:13 +0000
Message-ID: <140779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140779
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Current implementation doesn't work for me, and others. Changes were discussed here: https://github.com/NixOS/nixpkgs/pull/97362#issuecomment-929201299

This will (hopefully only temporarily) remove the secureon:tm: support, it seemed to me like nobody uses it anyway. Systemd didn't really support it and nobody complained for 3 years. I'll be sure to add support again once https://github.com/systemd/systemd/pull/20926 makes progress.

EDIT: it got merged, all that's missing now is that the next systems version releases.

Example from my config:
```nix
  networking.interfaces = {
    enp8s0 = {
      useDHCP = true;
      wakeOnLan = {
        enable = true;
      };
    };
  };
```
###### Things done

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
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140779
base-commit: 42142a6a2a11e64e934903bf971d514600f81338
