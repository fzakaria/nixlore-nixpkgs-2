From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode-with-system-extensions: WIP
Date: Thu, 02 Dec 2021 02:37:30 +0000
Message-ID: <148235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148235
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a **work in progress / draft**, an idea that I had for quite some time and I finally got some time to implement.

This **works really well** (on both stable and unstable) and **leave room for you to install extensions dynamically** while profiting from our nixpkgs integrated extensions set (which is sometimes required).

However, major thing (in my opinion) that remain is that I **wasn't able to avoid the big ~126MiB electron copy**. Also some cleanup required depending on the chosen solution. Note that this will get reclaimed back on `nix-store --optimise` (hardlinking both copies), however I would prefer to avoid this.

I wanted to **get some fresh ideas how to get rid of this copy**. I tried some `LD_PRELOAD` patch but this was a failure, the programs fails to load. The ideal would be that **upstream do something about it** (see [[Feature Request]: Add an option to specify the resource directory · Issue #31121 · electron/electron](https://github.com/electron/electron/issues/31121)), however that might not happen soon unless we feed them with some well crafted PR (which I wasn't yet able to do). **Patching our copy is not yet an option** as we're **not yet building electron ourselves from sources** (see #17073).

To make it work on stable, you need to add the following lines as well (after the `code` electron binary copy):
```bash
# For some reason the following is required on stable 21.09 but not unstable
# as of 2021/12/01:
symlink_reinstall_as_real_copy "$out/lib/vscode/resources/app/node_modules.asar"
```
Here's a ref to the issue comment that gave me this idea in the first place:

 -  [Allow extensions to be installed for all users · Issue #56614 · microsoft/vscode](https://github.com/microsoft/vscode/issues/56614)

     -  [Dampfwalze commented on Sep 23](https://github.com/microsoft/vscode/issues/56614#issuecomment-697961001)

         >  In the install directory of VSCode is an extensions folder in
         >  \Microsoft VS Code\resources\app\extensions. Simply copy all
         >  necessary extensions in here and you are good to go!

###### Motivation for this change

Allow users to dynamically install extension while still being backed by our fine well integrated extension set.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Extra system / builtin extensions are all displayed in vscode's extensions pane (`ctrl+shift+x`) alongside other builtins when typing `@builtin` in the search box. Extensions all seem to work fine (I am currently working with a huge set of extra builtin extensions  `> 20`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/148235
base-commit: 971b383a28f4baee8ea3931af4840fa221929fd6
