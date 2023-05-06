From: "cbr9" <cbr9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 1Password: op-ssh-sign nowhere in PATH
Date: Sat, 06 May 2023 15:14:51 +0000
Message-ID: <230357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230357
X-GitHub-Login: cbr9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit signing with 1Password requires op-ssh-sign. Up until now, I found that it was linked in `/run/current-system/sw/share/1password/op-ssh-sign`, which wasn't in PATH either, but at least it wasn't a file directly from the store. However, a recent update has wiped this symlink (the entire folder), and rebuilding doesn't recreate it. I had to include a path to a file in the store directly in my git config, which is not too clean.

All the 1Password binaries are in path except for this one. Isn't it possible to add this to some folder in PATH?

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `which op-ssh-sign`
2. Not found

### Expected behavior
The program should be found


### Notify maintainers
- @timstott 
- @savannidgerinel 
- @maxeaubrey 
- @SebTM 

### Metadata
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.27, NixOS, 23.05 (Stoat), 23.05pre481202.3e313808bd2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(cabero): `"home-manager, nixpkgs"`
 - channels(root): `"nixos, unstable"`
 - nixpkgs: `/home/cabero/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230357
