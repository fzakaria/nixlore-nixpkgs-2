From: "adenseaman" <adenseaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/davical: init
Date: Sat, 01 May 2021 16:30:57 +0000
Message-ID: <121406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121406
X-GitHub-Login: adenseaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adding a more robust CalDAV and CardDAV option to NixOS ecosystem

###### Things done

- [x] Tested using sandboxing (in NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

* This is a web app so it doesn't have any binaries.  But I built it into a NixOS container and verified that it works properly by using its web service to create a new user and uploaded thousands of calendar and address book items to it using vdirsync.  It also passes the NixOS test I made for it.
* It has an initialization service that automatically initializes the necessary database on first install and updates it when a new version is detected.  I've tested this service for correct operation, too.
* DAViCal closure is 44 MB in size according to "nix path-info -S"

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121406
base-commit: 152fa5414c3ed2ba9c796e52de261028e0efba61
