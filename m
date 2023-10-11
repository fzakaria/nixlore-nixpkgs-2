From: "dukeofcool199" <dukeofcool199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `prefetch-npm-deps` and `npmBuildPackage` fail to resolve npm dependencies
Date: Wed, 11 Oct 2023 02:12:43 +0000
Message-ID: <260331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260331
X-GitHub-Login: dukeofcool199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when I attempt to build an npm package using `npmBuildPackage` or prefetch the npm dependencies with `prefetch-npm-deps` i am met with the following error

```
Error: https://registry.npmjs.org/@ampproject/remapping/-/remapping-2.2.1.tgz: Dns Failed: resolve dns name 'registry.npmjs.org:443': Device or resource busy (os error 16)

Caused by:
    Device or resource busy (os error 16)
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. clone my sample repo https://github.com/dukeofcool199/astrojs-nix
2. try to fetch the dependencies with `prefetch-npm-deps package-lock.json`
3. (optional) try to build the package with `nix build`

### Expected behavior
I expected 
  * `prefetch-npm-deps` to give me a hash
  * `npmBuildPackage` to build my node package

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
thread on nixos matrix chat with @lilyinstarlight 
https://matrix.to/#/!KqkRjyTEzAGRiZFBYT:nixos.org/$-UCOzrYvqiM8Jh_T28Eb7apvkQq7oyvkli2rEHN3tyc?via=nixos.org&via=matrix.org&via=tchncs.de

### Notify maintainers
@lilyinstarlight 

### Metadata 


```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.51, NixOS, 23.05 (Stoat), 23.05.20230907.4f77ea6`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.17.0`
 - channels(jenkin): `""`
 - channels(root): `"nixos-22.11, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260331
