From: "andrewbaxter" <andrewbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing `tail`/`head`/`awk` when calling `mount.bcachefs`
Date: Sun, 04 Jun 2023 14:09:41 +0000
Message-ID: <235877.c1575584137@nixpkgs.nixlore.dev>
In-Reply-To: <235877@nixpkgs.nixlore.dev>
References: <235877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235877#issuecomment-1575584137
X-GitHub-Login: andrewbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's also failing calls to `bcachefs` from the same package
```
[pid  1414] newfstatat(AT_FDCWD</home/...>, "/nix/store/zs39mqfazj1b9s4z77mlajhzl088wa02-getopt-1.1.6/bin/bcachefs",  <unfinished ...>
[pid  1414] newfstatat(AT_FDCWD</home/...>, "/nix/store/mjj7p66mgh3hm775lcff963fgddhsgxc-util-linux-2.39-bin/bin/bcachefs", 0x7ffd418f1430, 0) = -1 ENOENT (No such file or directory)
[pid  1414] newfstatat(AT_FDCWD</home/...>, "/nix/store/l8g5py3i39sq8afzi9vfmpw5igbqs84r-coreutils-9.1/bin/bcachefs", 0x7ffd418f1430, 0) = -1 ENOENT (No such file or directory)
[pid  1414] newfstatat(AT_FDCWD</home/...>, "/nix/store/rw2r8jqvbsmpq5kmgwvkv9pd833k9h3z-gawk-5.2.1/bin/bcachefs", 0x7ffd418f1430, 0) = -1 ENOENT (No such file or directory)
[pid  1414] newfstatat(AT_FDCWD</home/...>, "/no-such-path/bcachefs", 0x7ffd418f1430, 0) = -1 ENOENT (No such file or directory)
```
stracing, execve for `.mount.bcachefs.sh-wrapped` only has this in PATH (after I tried adding gawk and util-linux):
```
"PATH=/nix/store/zs39mqfazj1b9s4z77mlajhzl088wa02-getopt-1.1.6/bin:/nix/store/mjj7p66mgh3hm775lcff963fgddhsgxc-util-linux-2.39-bin/bin:/nix/store/l8g5py3i39sq8afzi9vfmpw5igbqs84r-coreutils-9.1/bin:/nix/store/rw2r8jqvbsmpq5kmgwvkv9pd833k9h3z-gawk-5.2.1/bin:/no-such-path"
```
i.e. PATH doesn't contain the package's own bin dir.
