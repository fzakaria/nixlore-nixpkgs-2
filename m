From: "Arteneko" <Arteneko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zathura - epub plugin doesn't seem to be loaded/handling epub files
Date: Tue, 10 Jan 2023 22:50:21 +0000
Message-ID: <210119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210119
X-GitHub-Login: Arteneko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The [zathura package definition](https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/applications/misc/zathura/wrapper.nix#L26), per my understanding, shows that epub-supporting plugins are installed by default.
I am trying to load and display/read epub files since it's my main document format, but zathura only loads (and fails) them as PDFs.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `zathura` from nixos 22.11 package index
2. run `zathura ./file.epub`

### Expected behavior

zathura opens the document without complaining and works out of the box.

### Screenshots

```
zathura Dans\ La\ Peau\ D\'Un\ Chien\ -\ Alexandra\ Horowitz.epub                                
error: cannot recognize version marker
warning: trying to repair broken xref
warning: repairing PDF document
warning: name is too long
warning: ... repeated 6 times...
error: invalid key in dict
warning: name is too long
warning: ... repeated 4 times...
error: invalid key in dict
warning: name is too long
warning: ... repeated 5 times...
error: invalid key in dict
error: invalid key in dict
error: invalid key in dict
error: invalid key in dict
error: invalid key in dict
warning: name is too long
warning: ... repeated 2 times...
error: invalid key in dict
warning: name is too long
error: invalid key in dict
warning: name is too long
error: invalid key in dict
error: invalid key in dict
error: invalid key in dict
error: invalid key in dict
error: invalid key in dict
warning: name is too long
error: invalid key in dict
warning: name is too long
error: no objects found
error: could not open document
```

### Additional context

I installed zathura using home-manager, with home-manager configured to inherit the nixos `configuraiton.nix` nixpkgs block.

### Notify maintainers

cc @grwlf @globin  @TethysSvensson

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 22.11 (Raccoon), 22.11.1137.dac57a4eccf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-unstable"`
 - channels(nyx): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210119
