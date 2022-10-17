From: "brprice" <brprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 22.05: emacs package lsp-treemacs broken
Date: Mon, 17 Oct 2022 12:29:28 +0000
Message-ID: <196414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196414
X-GitHub-Login: brprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In NixOS 22.05, the emacs melpa packages lsp-treemacs and treemacs have incompatible versions, breaking lsp-treemacs.
(In particular, the "Errors List" does not work: I cannot expand the tree to see individual errors, and attempting to do so just replicates the top-level tree heading)
This is an instance of https://github.com/emacs-lsp/lsp-treemacs/issues/137.

NB: see "Additional Context" below for a (hacky) fix

### Steps To Reproduce
Unfortunately I don't have a small/simple reproducer to hand, but could cobble one together if requested.

Steps to reproduce the behavior:
1. Run (emacs+packages from) NixOS-22.05: `systemPackages = [ pkgs.emacsWithPackages(epkgs: [epkgs.melpaPackages.lsp-treemacs])]`
2. Have some project with a language server which will display an error (I notice this with haskell-language-server, but I assume it is independent of which lsp server one runs)
3. Open the code in emacs and run `M-x lsp-treemacs-errors-list` to open the error list, which starts collapsed
4. Attempt to unfold the tree of errors (using `<TAB>`) and notice that it does not unfold, but replicates the top-level text.

### Expected behavior
The tree should unfold.

### Screenshots
Buggy:
![2022-10-17-131921_824x170_scrot](https://user-images.githubusercontent.com/5623458/196175433-de24c511-4a21-4253-8afd-59ee544a47bf.png)

Expected:
![2022-10-17-131746_768x221_scrot](https://user-images.githubusercontent.com/5623458/196175431-83db89a1-2ab3-4d8c-8c59-b20fec14cd4e.png)

### Additional context

This issue started recently, with https://github.com/NixOS/nixpkgs/pull/193992 which bumped the version of treemacs to one which included a breaking change.
Potentially this affects other packages that integrate with treemacs.
(In unstable (just judging from the source code) this would have been a problem after the PR https://github.com/NixOS/nixpkgs/pull/191769, but fixed in the next melpa bump 6a6e746bbfbaccbf605c89286b539b894f8306a7)

I have manually edited `recipies-archive-melpa.json` to update the lsp-treemacs version and can confirm it works, but I don't know what the proper solution is since it appears that NixOS 22.05 does not normally get emacs package bumps.
See https://github.com/brprice/nixpkgs/tree/fix-melpa-lsp-treemacs

### Notify maintainers
@adisbladis (emacs maintainer)
@AndersonTorres (often updates melpa packages)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
(Note: I am running a flakes-based system without any channels added, so I have adjusted the command, and it warns about nix search paths. I am also running a version of nix from
https://github.com/edolstra/nix/tree/lazy-trees.)
```console
[user@system:~]$ nix run nixpkgs#nix-info -- -m
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «string»:1:9: (source not available)
(use '--show-trace' to show detailed location information)
 - system: `0`
 - host os: `Linux 5.15.72, NixOS, 22.05 (Quokka), 22.05.20221017.b96156f`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0pre20221012_12dd8d4`
 - channels(root): `""`
 - channels(ben): `""`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «string»:1:1: (source not available)
 - nixpkgs: `0`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196414
