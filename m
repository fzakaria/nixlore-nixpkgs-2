From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bup: 0.31 -> 0.32
Date: Tue, 19 Jan 2021 17:35:32 +0000
Message-ID: <109922.c763002149@nixpkgs.nixlore.dev>
In-Reply-To: <109922@nixpkgs.nixlore.dev>
References: <109922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109922#issuecomment-763002149
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and tested basic save/restore functionality:
```
$ export BUP_DIR=$PWD/bup-test

$ bup init
hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint: 	git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint: 	git branch -m <name>
Initialized empty Git repository in /home/rnhmjoj/bup-test/

$ bup index src/nixboot/
Indexing: 110, done (1169 paths/s).

$ bup save -n nixboot src/nixboot --strip
Reading index: 110, done.
Saving: 99.98% (18217/18221k, 110/110 files), done.

$ bup ls nixboot/latest
LICENSE       coreboot.nix  result        systems
README.md     gbe.nix       scripts
rnhmjoj@wigfrid i~

$ bup cat-file nixboot/latest/README.md | head
# Nixboot

### Simple declarative and reproducible coreboot images

This repository contains a minimal interface to build coreboot images using Nix.
Coreboot is already near 100% binary reproducible and can be configured via
[Kconfig](https://doc.coreboot.org/getting_started/kconfig.html); however
the process is somewhat involved: it requires maintaining a local checkout of
the coreboot source, several config files and shell scripts. Nixboot automates
this process and allows to control it declaratively from a single file.

$ bup restore nixboot/latest/README.md
Restoring: 1, done.
rnhmjoj@wigfrid i~

$ stat README.md
  File: README.md
  Size: 3694      	Blocks: 8          IO Block: 4096   regular file
Device: 2eh/46d	Inode: 4985786     Links: 1
Access: (0644/-rw-r--r--)  Uid: ( 1000/ rnhmjoj)   Gid: (  100/   users)
Access: 2020-12-31 01:23:40.975197000 +0100
Modify: 2020-12-31 01:23:25.667021000 +0100
Change: 2021-01-19 18:30:46.480908108 +0100
 Birth: -
```
