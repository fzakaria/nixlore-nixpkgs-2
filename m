From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit fails on a repository that can be cloned with git
Date: Thu, 04 Mar 2021 21:57:31 +0000
Message-ID: <115145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115145
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**To Reproduce**
Steps to reproduce the behavior:
1. Run `nix-prefetch-git --fetch-submodules https://git.nuegia.net/webbrowser.git --rev v29.1.1`

Instead of fetching the specified rev, it produces:
```
Initialized empty Git repository in /tmp/git-checkout-tmp-021Cutl5/webbrowser/.git/
fatal: dumb http transport does not support shallow capabilities
Fetching objects: 1705, done.
From https://git.nuegia.net/webbrowser
 * [new branch]      faviconleak -> origin/faviconleak
 * [new branch]      master      -> origin/master
 * [new tag]         28.8.4      -> 28.8.4
 * [new tag]         28.8.5      -> 28.8.5
 * [new tag]         29.0.0rc1   -> 29.0.0rc1
 * [new tag]         29.0.0rc2   -> 29.0.0rc2
 * [new tag]         29.0.0rc3   -> 29.0.0rc3
 * [new tag]         v29.0.0     -> v29.0.0
 * [new tag]         v29.1.0     -> v29.1.0
 * [new tag]         v29.1.1     -> v29.1.1
Unrecognized git object type: tag
Unable to checkout refs/tags/v29.1.1 from https://git.nuegia.net/webbrowser.git.
```
However, the revision can be fetched with git:
```
git clone https://git.nuegia.net/webbrowser.git
cd webbrowser
git checkout v29.1.1
```
**Notify maintainers**

@primeos  @thomasjm

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.18, NixOS, 21.05pre273435.0aeba64fb26 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(eduardosm): `""`
 - channels(root): `"nixos-21.05pre273435.0aeba64fb26"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115145
