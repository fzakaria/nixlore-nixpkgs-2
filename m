From: "meztihn" <meztihn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Intellij IDEA: broken git pull/push through ssh due to `GLIBC_ABI_DT_RELR' not found
Date: Wed, 23 Aug 2023 09:24:56 +0000
Message-ID: <250938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250938
X-GitHub-Login: meztihn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Git pull/push actions inside IDEA fail (including manually inputted through embedded terminal).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open a project with git repository (with ssh auth?).
2. Try to pull.

```console
git -c credential.helper= -c core.quotepath=false -c log.showSignature=false fetch origin --recurse-submodules=no --progress --prune
/usr/bin/ssh: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_ABI_DT_RELR' not found (required by /nix/store/vq3sdi8l15rzfl5zvmwpafrzis4sm6xf-glibc-2.37-8/lib/libpthread.so.0)
```

### Expected behavior
Successful update.

### Additional context
I use Ultimate edition, but I guess it will be reproducable in Community edition as well. Otherwise IDEA works fine.
IDEA installed by jetbrains-toolbox from Nix don't have this issue (because it's installed without isolation, I guess?).
Standalone Git from Nix works fine as well.
Path to Git executable: Auto-detected: /nix/store/dfkvqi6182s94jdf123z3rqn0i84mr1c-git-2.41.0/bin/git

### Notify maintainers
@edwtjo 
@gytis-ivaskevicius 
@steinybot 
@AnatolyPopov 

### Metadata
```console
~ > nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-79-generic, Linux Mint, 21 (Vanessa), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250938
