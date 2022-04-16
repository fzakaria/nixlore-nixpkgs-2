From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] gnomeExtensions: improve update script
Date: Sat, 16 Apr 2022 23:00:45 +0000
Message-ID: <168981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168981
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- Fix some typos
- Script can be called from any location, `collisions.json` and  `extensions.json` will be created next to it
- Get `metadata.json` from nix store, so it only has to be downloaded once
- Fix upstream bug where `metadata.json` missing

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

This extension (<https://extensions.gnome.org/extension/1460/vitals>) version `53` has no `metadata.json`. If you download it throught the web page it has one...

Webpage link: <https://extensions.gnome.org/extension-data/VitalsCoreCoding.com.v53.shell-extension_v1BI2FB.zip>
Generated link: <https://extensions.gnome.org/extension-data/VitalsCoreCoding.com.v53.shell-extension.zip>
```
INFO:root:Processing 'Vitals@CoreCoding.com'
DEBUG:root:[Vitals@CoreCoding.com] Downloading v53
Traceback (most recent call last):
  File "/home/rhoriguchi/Git/nixpkgs/pkgs/desktops/gnome/extensions/update-extensions.py", line 268, in <module>
    processed_extension = process_extension(raw_extension)
  File "/home/rhoriguchi/Git/nixpkgs/pkgs/desktops/gnome/extensions/update-extensions.py", line 193, in process_extension
    shell_version_map: Dict[ShellVersion, Dict[str, str]] = generate_extension_versions(shell_version_map, uuid)  # type: ignore
  File "/home/rhoriguchi/Git/nixpkgs/pkgs/desktops/gnome/extensions/update-extensions.py", line 111, in generate_extension_versions
    fetch_extension_data(uuid, str(extension_version))
  File "/home/rhoriguchi/Git/nixpkgs/pkgs/desktops/gnome/extensions/update-extensions.py", line 70, in fetch_extension_data
    with open(os.path.join(path, "metadata.json"), "r") as out:
FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/g9naba5wqzj19alkizj7ah01hmx43y2n-VitalsCoreCoding.com.v53.shell-extension.zip/metadata.json'
```
How should that edge case be handled? @jtojnar @piegamesde

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168981
base-commit: 10f8f094b8e1012fab9abbe374cf11ca2ce9a098
