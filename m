From: "nmasur" <nmasur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adding contour to `enableAllTerminfo` breaks aarch64
Date: Mon, 02 Oct 2023 03:37:48 +0000
Message-ID: <258515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258515
X-GitHub-Login: nmasur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
PR #253334 introduced the [contour](https://github.com/NixOS/nixpkgs/blob/91b8537619df82351e1c6c5a15b0132e46ae6b2d/pkgs/applications/terminal-emulators/contour/default.nix) package to the `environment.enableAllTerminfo` [option](https://search.nixos.org/options?channel=unstable&show=environment.enableAllTerminfo&from=0&size=50&sort=relevance&type=packages&query=environment.enableallterminfo). However, contour is [marked as broken](https://github.com/NixOS/nixpkgs/blob/91b8537619df82351e1c6c5a15b0132e46ae6b2d/pkgs/applications/terminal-emulators/contour/default.nix#L101) on aarch64 which means attempting to enable this option on aarch64 hosts will now fail to build.

This is my first time reporting a bug, so let me know if I'm making any mistakes. Thanks!

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run NixOS on an Aarch64 machine.
2. Set `environment.enableAllTerminfo` to `true`.
3. Update to latest `nixos-unstable`.
4. See the following error:

```
error: Package ‘contour-0.3.1.200’ in /nix/store/8lg5579v1k5mc63ypzfagrcl8l32x3bh-source/pkgs/applications/terminal-emulators/contour/default.nix:102 is marked as broken, refusing to evaluate.
```

### Expected behavior
It would be helpful if broken packages were skipped by this module for unsupported architectures, thereby restoring previous behavior. Or, ideally, fixing the Aarch64 build of `contour` would be even better.

### Notify maintainers

@fortuneteller2k (contour)
@nbrad (terminfo change)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.5.1, NixOS, 23.11 (Tapir), 23.11.20230927.8a86b98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/0n8q68c3l6h3p9r0066ybggjnnnckp7c-9incrwprw2s90minyy0gpmwbxmrkcx1v-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258515
