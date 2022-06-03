From: "sshilovsky" <sshilovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: caja-with-extensions doesn't install .desktop files into $XDG_DATA_DIRS
Date: Fri, 03 Jun 2022 11:05:13 +0000
Message-ID: <176089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176089
X-GitHub-Login: sshilovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
caja-with-extensions doesn't install .desktop files into $XDG_DATA_DIRS

In particular, after installing caja-with-extensions, other applications aren't able to run it when they need to show folder content to the user.

caja package does install .desktop files, and doesn't have this problem.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `$ nix-shell -p mate.caja-with-extensions`
2. ```$ find `echo $XDG_DATA_DIRS|tr ":" " "` -name 'caja*.desktop'```

no `caja*.desktop` entries found

### Expected behavior
multiple `caja*.desktop` records should be found, like with `caja` package


### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.0, NixOS, 22.05 (Quokka), 22.05.379.08950a6e29c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176089
