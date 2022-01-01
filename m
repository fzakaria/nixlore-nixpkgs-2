From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fuse: use fuse3 as default.
Date: Sat, 01 Jan 2022 22:58:55 +0000
Message-ID: <150502.c1003631667@nixpkgs.nixlore.dev>
In-Reply-To: <150502@nixpkgs.nixlore.dev>
References: <150502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150502#issuecomment-1003631667
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'd be nice if someone could check what other distributions do and if there are compatibility issues. Upstream recommends the `3` suffix. E.g. https://github.com/libfuse/libfuse/blob/d709c24cbd9e1041264c551c2a4445e654eaf429/ChangeLog.rst#libfuse-300-2016-12-08:
> NOTE TO PACKAGERS:

> libfuse 3 is designed to be co-installable with libfuse 2. However, some files will be installed by both libfuse 2 and libfuse 3 (e.g. /etc/fuse.conf, the udev and init scripts, and the mount.fuse(8) manpage). These files should be taken from libfuse 3. The format/content is guaranteed to remain backwards compatible with libfuse 2.
>
> We recommend to ship libfuse2 and libfuse3 in three separate packages: a libfuse-common package that contains files shared by libfuse 2+3 (taken from the libfuse3 tarball), and libfuse2 and libfuse3 packages that contain the shared library and helper programs for the respective version.

> The fusermount and mount.fuse binaries have been renamed to fusermount3 and mount.fuse3 to allow co-installation of libfuse 2.x and 3.x

I quickly looked at Ubuntu 20.04 LTS:
```console
$ fusermount --version
fusermount version: 2.9.9
# But installing fuse3 will remove fuse:
$ apt -qqqs install fuse3
Inst libfuse3-3 (3.9.0-2 Ubuntu:20.04/focal [amd64])
Remv fuse [2.9.9-3] [ntfs-3g:amd64 ]
Inst fuse3 (3.9.0-2 Ubuntu:20.04/focal [amd64])
Conf libfuse3-3 (3.9.0-2 Ubuntu:20.04/focal [amd64])
Conf fuse3 (3.9.0-2 Ubuntu:20.04/focal [amd64])
```

And Debian 10: Same result (considering the major versions).

Edit: Arch seems to use that suffix for fuse3 as well: https://archlinux.org/packages/extra/x86_64/fuse3/
