From: "anirudhb" <anirudhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim-utils: fix vim-plug plugins
Date: Sat, 18 Sep 2021 01:26:00 +0000
Message-ID: <138349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138349
X-GitHub-Login: anirudhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vim-plug seems to not tolerate paths like `/nix/store/j67cqwvfrpq89ijvjdf1rhnk696hjv92-vimplugin-deoplete.nvim-2021-09-02/./.`. This PR adds a simple helper that strips the `/.` off, which makes vim-plug happy and able to load the plugin.

###### Motivation for this change
vim-plug seems to have broke

Should close #138084

###### Things done
Added a helper to strip repeated `/.` from paths. This is used when generating the `Plug` lines.

- Built with on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Tested by building a home-manager nvimrc which makes use of this
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138349
base-commit: 8727b94cca6ac27d153d012dd23ca259507b1d73
