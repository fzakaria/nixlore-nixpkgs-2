From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ostree errors: TLS support is not available
Date: Fri, 16 Apr 2021 15:35:48 +0000
Message-ID: <119634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119634
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I try to pull from a remote repository using ostree, it fails.

Note that flatpak is not affected, just ostree.

**To Reproduce**
Steps to reproduce the behavior:
```sh
$ nix-shell -p ostree
$ mkdir foo
$ ostree --repo=foo init
$ ostree --repo=foo remote add flathub https://dl.flathub.org/repo/
$ ostree --repo=foo pull flathub org.freedesktop.Sdk/x86_64/20.08
error: TLS support is not available
```
**Expected behavior**
It would download the source files of org.freedesktop.Sdk (actually I'm not sure I'm doing that part right, but the TLS error seems like a Nix problem)

**Notify maintainers**
@copumpkin 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.27, NixOS, 21.05pre281538.9e377a6ce42 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(root): `"nixos-21.05pre281538.9e377a6ce42, nixos-hardware"`
 - channels(qolen): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: ostree
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119634
