From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unionfs-fuse: 2.1 -> 2.2
Date: Fri, 24 Sep 2021 20:05:35 +0000
Message-ID: <138879.c926889472@nixpkgs.nixlore.dev>
In-Reply-To: <138879@nixpkgs.nixlore.dev>
References: <138879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138879#issuecomment-926889472
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://nixos.org/manual/nixpkgs/unstable/#reviewing-contributions-package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
- [ ] all depending packages build (none!)

##### Possible improvements

None.

##### Comments

Tested by using it inside an initrd to compose a nix-store for network boot.  Works fine!

```
root@nixos-pxe:~> ls -l `which unionfs`
lrwxrwxrwx 2 root root 72 Jan  1  1970 /run/current-system/sw/bin/unionfs -> /nix/store/7y42agn4qdcxzywx4vmvswflbp0zkvrw-unionfs-fuse-2.2/bin/unionfs

root@nixos-pxe:~> unionfs --version
unionfs-fuse version: 2.2
FUSE library version: 2.9.9
fusermount version: 2.9.9
using FUSE kernel interface version 7.19
```

The other binaries in `/nix/store/7y42agn4qdcxzywx4vmvswflbp0zkvrw-unionfs-fuse-2.2/bin/` also work properly when invoked with `--help`.

Package metadata appears to be up to date (license, homepage, ..).

I have no objections against merging this pull request.
