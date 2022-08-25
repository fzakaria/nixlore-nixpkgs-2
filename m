From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] yabai: 3.3.10 -> 4.0.4
Date: Thu, 25 Aug 2022 20:57:19 +0000
Message-ID: <188322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188322
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
This updates yabai to the latest version, which is required (from what I can tell) for it to function properly on modern MacOS versions. The old version used to flash and swap window positions constantly for me on 12.5.1, and that's entirely fixed with this update.

One thing I couldn't get to work natively is loading their scripting addition, which allows for more control over windows/spaces.
```shell
~/nix/nixpkgs > ./result/bin/yabai --load-sa                                                                                                                           
yabai: scripting-addition either failed to load or could not inject payload into Dock.app! Error: -1708
```
After looking into it i found those commands execute `/Library/ScriptingAdditions/yabai.osax/Contents/MacOS/mach_loader` under the hood, curiously doing that manually with `sudo mach_loader` loads the scripting addition just fine. That's not very intuitive though, so I wrote a script which does it for you which can be integrated into the home-manager/nix-darwin modules in the future. Notified upstream of the problem here: https://github.com/koekeishiya/yabai/discussions/1244#discussioncomment-3478453

I couldn't get cross compilation for aarch64-darwin to work, so ive marked it as broken on there. Highly doubt that's a regression anyways.

See [the changelog](https://github.com/koekeishiya/yabai/blob/v4.0.2/CHANGELOG.md) for more information.

cc @cmacrae @shardulbee

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [X] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and “core” functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/188322
base-commit: 30ec7dc6416c7b3d286d047ec905eaf857f712f9
