From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_qgis:_3.16.10_=E2=86=92_3.16.12?=
Date: Sat, 23 Oct 2021 19:15:06 +0000
Message-ID: <142685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142685
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Motivation for this change is to update QGIS to the latest LTS (Long Term Support) version.

###### Things done

* This PR is updating QGIS LTS (Long Term Support) from version 3.16.10 to the latest 3.16.12
* This PR also drops [fc1ac8bef8dcc3194857ecd32519aca4867b4fa1 patch](https://github.com/qgis/QGIS/commit/fc1ac8bef8dcc3194857ecd32519aca4867b4fa1.patch) which is now included in 3.16.12 release. `fetchpatch` code snipped was left in code, commented out as an example in case another patches will be needed in the future.

I successfully tested built app (`nix-build -A qgis`) on my NixOS 21.05 system with QGIS project test datasets
```
nixpkgs/code git:(qgis-3.16.12) ./result/bin/qgis
```
![screen-imincik-2021-10-23-21_13_20](https://user-images.githubusercontent.com/476346/138568684-1473ab40-e196-4649-8bae-436096f8b768.png)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/142685
base-commit: ae34eb17cb0c23000f24f64e0c9fc1c5ba9709ba
