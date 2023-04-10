From: "DanielSiepmann" <DanielSiepmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fzf 0.39.0 missing runtime dependency bc
Date: Mon, 10 Apr 2023 14:48:02 +0000
Message-ID: <225579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225579
X-GitHub-Login: DanielSiepmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing and using fzf breaks with the following error message:

```
.nix-profile/bin/fzf-tmux: line 183: bc: command not found
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install fzf with tmux integration, I did it via home manager modules
2. Call fzf with tmux integration within tmux

### Expected behavior
The tmux pop up appears with history to filter

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@Br1ght0ne @Ma27 @zowoq

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.105, NixOS, 23.05 (Stoat), 23.05pre470969.0e19daa510e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos, nixos-hardware, phps"`
 - channels(daniels): `"home-manager, nixpkgs, phps"`
 - nixpkgs: `/home/daniels/.nix-defexpr/channels/nixpkgs`
```

Looks like this got introduced with https://github.com/NixOS/nixpkgs/pull/224377. The runtime dependency was added with that new version: https://github.com/junegunn/fzf/compare/0.38.0...0.39.0#diff-29747b0804ea04e1d230bd8651260a6b8687374cc1ae4c2d70ec26f05c4f719bR183 Line 183 of file `bin/fzf-tmux` I wasn't able to find a proper URL to link to that line within the diff.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225579
