From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fantasia-archive: init at 0.1.10
Date: Tue, 16 May 2023 19:43:36 +0000
Message-ID: <232290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232290
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Packaged [fantasia-archive](https://github.com/Elvanos/fantasia-archive).

One issue I've encountered is that when I run `fantasia-archive` on my system, it gives the following error:
```
[2:0516/111619.911273:FATAL:gpu_data_manager_impl_private.cc(445)] GPU process isn't usable. Goodbye.
```
From what I've gathered, this is [an issue with Electron on Nvidia GPUs that can be prevented by running with the `--disable-gpu-sandbox` flag](https://github.com/balena-io/etcher/issues/3639#issuecomment-981052011), so I don't believe it's something wrong with my packaging. However, it wouldn't be ideal to have this break the .desktop file and have Fantasia Archive only usable from the terminal, so I've set the execution command of the .desktop file to be `fantasia-archive || fantasia-archive --disable-gpu-sandbox`. This way, if the user has a Nvidia GPU, it can fallback to disabling the GPU sandbox.

In addition, I've put fantasia-archive under the "office" category. Since it's essentially a writing program with a lot of extra bells and whistles, I figured it'd fit there. It might be better-suited to "misc" though, I'm not sure.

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/232290
base-commit: 1eae9f8f1b6a444b15d9037d4b8f2ca7da045a3f
