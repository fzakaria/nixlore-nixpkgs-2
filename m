From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ceph: bluestore doesn't work
Date: Tue, 09 Feb 2021 21:50:43 +0000
Message-ID: <112589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112589
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Using ceph-volume to create a new bluestore-backed OSD doesn't work.

**To Reproduce**
Steps to reproduce the behavior:
1. ceph-volume lvm create --data /dev/sda --bluestore --no-systemd

**Expected behavior**
A clear and concise description of what you expected to happen.

A new Bluestore OSD (on LVM) is successfully provisioned.

Switching RocksDB to the Ceph-bundled copy rather than the OS version makes it work. I note that the Ceph NixOS test uses filestore instead.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@adevress @alexanderkjeldaas @johanot @krav

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.89, NixOS, 21.03pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - nixpkgs: `/home/lukegb/depot/third_party/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: ceph
# a list of nixos modules affected by the problem
module: ceph
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112589
