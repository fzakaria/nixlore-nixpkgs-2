From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kcm-wacomtablet not working
Date: Sat, 12 Dec 2020 01:06:37 +0000
Message-ID: <104384.c743561448@nixpkgs.nixlore.dev>
In-Reply-To: <104384@nixpkgs.nixlore.dev>
References: <104384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104384#issuecomment-743561448
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to strace, the missing library file is either `libkcm_wacomtablet.so` or `kcm_wacomtablet.so`.

```strace
statx(AT_FDCWD, "/run/wrappers/lib/qt-5.15.0/plugins/kcms/kcm_wacomtablet", AT_STATX_SYNC_AS_STAT, STATX_ALL, 0x7fff18570510) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/run/wrappers/lib/qt-5.15.0/plugins/kcms/kcm_wacomtablet.so", AT_STATX_SYNC_AS_STAT, STATX_ALL, 0x7fff18570510) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/run/wrappers/lib/qt-5.15.0/plugins/kcms/libkcm_wacomtablet", AT_STATX_SYNC_AS_STAT, STATX_ALL, 0x7fff18570510) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/run/wrappers/lib/qt-5.15.0/plugins/kcms/libkcm_wacomtablet.so", AT_STATX_SYNC_AS_STAT, STATX_ALL, 0x7fff18570510) = -1 ENOENT (No such file or directory)
```

The latter is provided by `pkgs.wacomtablet`, so it somehow needs to be made discoverable in the environment of kcmshell5.
