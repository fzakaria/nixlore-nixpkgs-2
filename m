From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutar: make reproducible by default
Date: Fri, 20 Oct 2023 20:20:46 +0000
Message-ID: <107251.c1773346007@nixpkgs.nixlore.dev>
In-Reply-To: <107251@nixpkgs.nixlore.dev>
References: <107251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107251#issuecomment-1773346007
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
$ tar --mtime="1" --owner=0 --group=0 --numeric-owner --sort=name xf
tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try 'tar --help' or 'tar --usage' for more information.
$ tar xf --mtime="1" --owner=0 --group=0 --numeric-owner --sort=name
tar: --mtime=1: Cannot open: No such file or directory
tar: Error is not recoverable: exiting now
$ tar xf blah --mtime="1" --owner=0 --group=0 --numeric-owner --sort=name
tar: blah: Cannot open: No such file or directory
tar: Error is not recoverable: exiting now
$ tar --mtime="1" --owner=0 --group=0 --numeric-owner --sort=name xf blah
tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try 'tar --help' or 'tar --usage' for more information.
```

tar seems to be very picky about it's arguments

Switched it to use `--append-flags`

if `-xf` was used then it could be at any point but we can't control all uses of tar
