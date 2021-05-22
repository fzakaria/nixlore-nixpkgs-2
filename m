From: "AkihiroSuda" <AkihiroSuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Sat, 22 May 2021 06:58:21 +0000
Message-ID: <122420.c846365328@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-846365328
X-GitHub-Login: AkihiroSuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `ls /mnt/foo` hangs up when the fs was mounted as `version=9p2000.L`.

- QEMU arg: `-virtfs local,path=/tmp/foo,mount_tag=foo,security_model=mapped-xattr`
- Guest command: `mount -t 9p -o trans=virtio,version=9p2000.L foo /mnt/foo`
- Guest OS: Ubuntu 21.04 (x86_64)

`version=9p2000.u` seemed working fine for small directories, but still seems to have several issues:

- The `:w` command of vim hangs up. The `C-x C-s` command of `mg` does not hang up, though.
- When the entire home directory is mounted, `ls /Users/foo` fails with `ls: reading directory '/Users/foo': Timer expired`. A workaround seems to be `security_model=none`.
