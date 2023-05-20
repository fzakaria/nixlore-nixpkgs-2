From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vorta: don't replace Exec line in desktop file
Date: Sat, 20 May 2023 16:37:16 +0000
Message-ID: <233046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233046
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This replacement breaks autostart feature. Let's say I have NixOS 22.11 installed with Vorta v0.8.9. I run it and enable autostart for the application in its settings. Then I decide to upgrade to NixOS unstable and Vorta is upgraded to v0.8.12. I will end up with situation like that:
```
nix on  master ➜  cat ~/.config/autostart/vorta.desktop 
[Desktop Entry]
Name=Vorta
GenericName=Backup Software
Exec=/nix/store/40f2r64929dlp6i2vcbx18za0qyan3zd-vorta-0.8.9/bin/vorta
Type=Application
Icon=com.borgbase.Vorta-symbolic
Categories=Utility;Archiving;Qt;
Keywords=borg;
StartupWMClass=vorta
StartupNotify=false
X-GNOME-Autostart-enabled=true
X-GNOME-Autostart-Delay=20

nix on  master ➜  vorta --version
Vorta 0.8.12

nix on  master ➜  cat ~/.nix-profile/share/applications/com.borgbase.Vorta.desktop 
[Desktop Entry]
Name=Vorta
GenericName=Backup Software
Exec=/nix/store/csq8wsdp93yniqznjfzm3j1ih0ll2w9l-vorta-0.8.12/bin/vorta
Type=Application
Icon=com.borgbase.Vorta-symbolic
Categories=Utility;Archiving;Qt;
Keywords=borg;
StartupWMClass=vorta

```
Hence, I propose we leave the Exec line as is provided by upstream. For example we don't replace the Exec line in keepassxc and the autostart feature works like a charm there between version upgrades.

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/233046
base-commit: fd8b18e404fe61853b9b80f60a7107f75bcdbd76
