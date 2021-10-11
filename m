From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] nixos/openldap: refactor the openldap module to make it safer and more versatile
Date: Mon, 11 Oct 2021 07:45:31 +0000
Message-ID: <141240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141240
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Changes
- Run OpenLDAP in [foreground](https://www.openldap.net/lists/openldap-technical/201908/msg00040.html)
- Use systemd's `StateDirectory` to create configuration dir (if it is the default config dir), and database dirs (if they are located under `/var/lib/openldap`)
- Forbid setting declarativeContents for database whos directory is not under `/var/lib/openldap` to avoid accidentally `rm -rf` of the whole directory
- Run both the prestart script and slapd as unprivileged user instead of root
- Change the default config directory to `/var/lib/openldap/slapd.d`

cc @kwohlfahrt

Todos
- [x] Test on my machine
- [x] Fix tests

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141240
base-commit: 15847b4b4fc260fb400880aa3cbee65a65f252c5
