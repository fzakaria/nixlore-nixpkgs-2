From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] modemmanager: 1.16.8 -> 1.16.10
Date: Tue, 10 Aug 2021 10:09:12 +0000
Message-ID: <133349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133349
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://lists.freedesktop.org/archives/modemmanager-devel/2021-August/008788.html
```
ModemManager 1.16.10
-------------------------------------------

  * QMI:
    ** Fixed use of uninitialized memory in the 3GPP registration logic when running NAS Set System Selection Preference.

  * MBIM:
    ** Remove trailing 'F' in ICCIDs.
    ** Increased the timeout of the first MBIM command after the port is opened, in order to leave time to the module to finish booting properly.

  * plugins:
    ** icera: fixed segfault during the connection reset logic.
    ** fibocom: add port type hints for the NL668-AM.
    ** fibocom: fix supporting QMI based devices.
    ** huawei: ignored ^LWURC URCs.
    ** huawei: fixed memory leak when processing GETPORTMODE hints.
    ** cinterion: increased ^SCFG? timeout to 120s.
    ** Updated all AT/QCDM/GPS port type hints in all plugins to bind them to TTY ports only.

  * Several other minor improvements and fixes.
```
Additionally fixes pname/directory to match the package.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/133349
base-commit: b75bb092e717a151bfe426833342337ff9b18d4a
