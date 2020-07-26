From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Raspberry Pi 4B SD-Card Install Image
Date: Sun, 26 Jul 2020 09:27:56 +0000
Message-ID: <93824.c663964744@nixpkgs.nixlore.dev>
In-Reply-To: <93824@nixpkgs.nixlore.dev>
References: <93824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93824#issuecomment-663964744
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I understand https://git.qemu.org/?p=qemu.git;a=commit;h=d8c08b1e6c7b1a5be1ec70e339437823a41b1946 a new version of qemu might fix that and allow us to use fakeroot again? Also I consistently get an image file with invalid permissions inside (the ones from my user) with this pull request.

@mohe2015 I also see subtle issues with building this from a multi-user install that I didn't notice before:

```
[julian@nixos:~]$ sudo ls
sudo: error in /etc/sudo.conf, line 0 while loading plugin "sudoers_policy"
sudo: /nix/store/dga8f95c24vziiir8xalmrfay4f3jxhg-sudo-1.8.31p1/libexec/sudo/sudoers.so must be owned by uid 0
sudo: fatal error, unable to load plugins

[julian@nixos:~]$ ls -lh /nix/store/dga8f95c24vziiir8xalmrfay4f3jxhg-sudo-1.8.31p1/libexec/sudo/sudoers.so
-r--r--r-- 1 julian users 393K Jan  1  1970 /nix/store/dga8f95c24vziiir8xalmrfay4f3jxhg-sudo-1.8.31p1/libexec/sudo/sudoers.so
```

Mmh. I think this can be fixed by using `mkfs.ext4` options:

```
                   root_owner[=uid:gid]
                          Specify the numeric user and group ID of the root directory.  If no UID:GID is  specified,
                          use  the user and group ID of the user running mke2fs.
```

Will try this later. Converting this PR to a draft until then to prevent people from merging it. :)
