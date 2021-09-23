From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] buildDotnetModule: init
Date: Thu, 23 Sep 2021 19:59:04 +0000
Message-ID: <139222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139222
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This adds an `buildDotnetModule` function, as to avoid code repitition when packaging dotnet applications. This should also make it a lot more beginner friendly, which is always nice. The only thing left to do is adding support for [lockfiles](https://devblogs.microsoft.com/nuget/enable-repeatable-package-restores-using-a-lock-file/) in upstream repositories.  Since Microsoft recommands adding this to your `gitignore`, I couldn't find any projects providing it.

When adding the documentation I noticed the `Dotnet` section never got included in the manual, is there a reason why? I enabled it, hope that is okay.

For now I've only switched over packages I maintain to this new function, but if this get's merged I can switch over the remaining few packages as well.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

@oxalica @kevincox @puffnfresh might be interested in this, seeing how you all maintain dotnet packages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/139222
base-commit: 1d88d6faedf9255f2fcb30b1e9b1065f4524ddf4
