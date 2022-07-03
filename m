From: "michaeljohnclancy" <michaeljohnclancy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update-patch-set.sh symlink breaks deployment using Krops (rsync) from MacOS/BSD to Linux
Date: Sun, 03 Jul 2022 20:36:54 +0000
Message-ID: <180046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180046
X-GitHub-Login: michaeljohnclancy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Deploying from MacOS to Linux fails as MacOS has a specific permission bit denoting symbolic links, whilst Linux doesn't recognise this. When attempting to sync a symbolic link over with `rsync --perms --links`, or more generally with `--archive`, the file is sent over, but fails when copying the permissions over as they are incompatible with Linux. This causes the nixpkgs deployment to fail.

There is only one symlink in this repository I believe, added in commit 652deba33e1c9d68fe1802c1c06d274328ac351c: pkgs/development/libraries/readline/update-patch-set.sh


### Steps To Reproduce
1. From MacOS, create a symbolic link "test" 
2. Attempt to send the file over to a Linux target, preserving the link and the permissions of it: `rsync -pl test remote:/test`

### Expected behavior
Expected to be able to deploy nixpkgs onto Linux from MacOS using Krops.

### Metadata
```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180046
