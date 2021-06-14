From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit can no longer fetch tags for dumb remotes
Date: Mon, 14 Jun 2021 16:21:58 +0000
Message-ID: <126848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126848
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`fetchgit` seems to have started to fail if dumb http transport is used to fetch a tag.

I think this is either due to the following reasons:

* `git` started to fail when getting passed `--depth` for `git fetch` if it isn't supported since 20.09 and thus `checkout_ref` now always fails
* #104714 removed the ability for `checkout_hash` to be able to clone arbitrary refs and more specifically `tags`

Seems more likely to me that the latter is the case (i. e. didn't find anything suspicious in the changelogs, so maybe the [comment in nix-prefetch-git](https://github.com/NixOS/nixpkgs/blob/ded9ec24f88b8fe20a2e49c13f1fbeb7ec2ace81/pkgs/build-support/fetchgit/nix-prefetch-git#L186) has been wrong all along).

**To Reproduce**

This was working in 20.09:
```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.fetchgit {
  url = "https://code.sterni.lv/logbook";
  rev = "v0.3";
  sha256 = "0000000000000000000000000000000000000000000000000000";
}
```
```console
$ nix-build test.nix
these derivations will be built:
  /nix/store/q4xccf2nyx4ybylsd70jchx5j4a8gri6-logbook.drv
building '/nix/store/q4xccf2nyx4ybylsd70jchx5j4a8gri6-logbook.drv'...
exporting https://code.sterni.lv/logbook (rev v0.3) into /nix/store/rjdcwn2b60l2c8flqlcjh2yfvjh1k4yy-logbook
Initialized empty Git repository in /nix/store/rjdcwn2b60l2c8flqlcjh2yfvjh1k4yy-logbook/.git/
fatal: dumb http transport does not support shallow capabilities
From https://code.sterni.lv/logbook
 * [new branch]      gh-pages   -> origin/gh-pages
 * [new branch]      master     -> origin/master
 * [new tag]         v0.1       -> v0.1
 * [new tag]         v0.2       -> v0.2
 * [new tag]         v0.3       -> v0.3
Unrecognized git object type: tag
Unable to checkout refs/tags/v0.3 from https://code.sterni.lv/logbook.
builder for '/nix/store/q4xccf2nyx4ybylsd70jchx5j4a8gri6-logbook.drv' failed with exit code 1
error: build of '/nix/store/q4xccf2nyx4ybylsd70jchx5j4a8gri6-logbook.drv' failed
```
**Expected behavior**

Succesfully builds the store path and fails with a hash mismatch error.

**Notify maintainers**

cc @thomasjm

**Metadata**
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.108, NixOS, 20.09.git.5b32d308c03 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-21.11pre294801.432fc2d9a67"`
 - channels(lukas): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126848
