From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild --use-remote-sudo fails with sudo error
Date: Tue, 06 Apr 2021 10:48:45 +0000
Message-ID: <118655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118655
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On a Google Cloud instance with [OS Login](https://cloud.google.com/compute/docs/oslogin) enabled, running
```
nixos-rebuild switch --target-host me@myhost --flake ..#wireguard-gateway --use-remote-sudo
```
fails with
```
sudo: you do not exist in the passwd database
```
There is some strange interaction with `nix-copy-closure` and SSH session reuse. It seems that if the first connection is established by `nix-copy-closure`, then some information is lost/not added to the session.

A workaround for this is to prepend the `nixos-rebuild` invocation with `NIX_SSHOPTS='-o ControlMaster=no'.

**To Reproduce**
Steps to reproduce the behavior:
1. Have a GCE instance with OS Login enabled
1. Install NixOS
1. Run `nixos-rebuild` as outlined above.
2. To workaround, run `NIX_SSHOPTS='-o ControlMaster=no' nixos-rebuild`

**Expected behavior**
Switch happens correctly

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**

The `getent` command correctly returns the user:
```
[ext_foo_gmail_com@wireguard-gateway:~]$ getent passwd $(whoami)
ext_foo_gmail_com::2812434188:2812434188::/home/ext_foo_gmail_com:/nix/store/6kxhv6s36p5l3jylxzwvqn4qm3fjkb63-bash-interactive-4.4-p23/bin/bash
```
OS Login uses [`NSS`](https://github.com/GoogleCloudPlatform/guest-oslogin/#nss-modules) to make the user available to the system

**Notify maintainers**

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.99, NixOS, 20.09.20210316.6557a3c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210308_1c0e3e4`
 - channels(root): `"nixos-20.09.3346.4d0ee90c6e2"`
 - channels(asymmetric): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118655
