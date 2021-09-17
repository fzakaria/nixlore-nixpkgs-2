From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: podman run doesn't work under user account
Date: Fri, 17 Sep 2021 12:10:20 +0000
Message-ID: <138266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138266
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Podman can't run containers when invoked by non-root user.

### Steps To Reproduce
Steps to reproduce the behavior:
1. get podman package
2. (optional) set `virtualisation.podman.enable = true` and do `nixos-rebuild switch`
3. run `podman run docker.io/library/alpine:latest`
4. getting
```console
Trying to pull docker.io/library/alpine:latest...
Getting image source signatures
Copying blob a0d0a0d46f8b done  
Copying config 14119a10ab done  
Writing manifest to image destination
Storing signatures
  Error processing tar file(exit status 1): potentially insufficient UIDs or GIDs available in user namespace (requested 0:42 for /etc/shadow): Check /etc/subuid and /etc/subgid: lchown /etc/shadow: invalid argument
Error: Error committing the finished image: error adding layer with blob "sha256:a0d0a0d46f8b52473982a3c466318f479767577551a53ffc9074c9fa7035982e": Error processing tar file(exit status 1): potentially insufficient UIDs or GIDs available in user namespace (requested 0:42 for /etc/shadow): Check /etc/subuid and /etc/subgid: lchown /etc/shadow: invalid argument
```

### Expected behavior
alpine container should start

### Notify maintainers
@adisbladis @saschagrunert @vdemeester @zowoq 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.43, NixOS, 21.05.993.93963c27b93 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.993.93963c27b93"`
 - channels(divankov): `"nixos-18.09-18.09.2574.a7e559a5504, nixpkgs-unstable-21.11pre312229.08ef0f28e3a, stable1803-18.03.133402.cb0e20d6db9, stable1809-18.09.2574.a7e559a5504, stable2003-20.03.3328.6d1a044fc9f, stable2009-20.09.4393.068984c00e0, stable2105-21.05.2873.6bfe71f2a4e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- podman
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138266
