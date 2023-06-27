From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect dependencies for cmp-related vimPlugins
Date: Tue, 27 Jun 2023 11:55:11 +0000
Message-ID: <240108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240108
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Many cmp-* plugins have dependencies like curl, fish, tmux etc. But those are not plugins. In result those programs are added to nvim runtimepath. Looks like it was introduced by https://github.com/NixOS/nixpkgs/commit/60ba9d65d326687bfec3a68f2c734a32cbbdd038.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build package e.g. `neovim.override {configure = {packages.myVimPackage = {start = [vimPlugins.cmp-git];};};}`
2. vim-pack-dir now contains curl and git directories.

### Expected behavior
Binaries should not be linked to runtimepath. Paths to binaries should be replaced in plugin source code or added to nvim's PATH (does it work with propagatedBuildInputs?).

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@theHedgehog0, @figsoda, @teto

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240108
