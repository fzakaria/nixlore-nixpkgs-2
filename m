From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_fetchCargoTarball_fails_with_=E2=80=9Cgzip:_Cannot_exec:_No?= =?utf-8?q?_such_file_or_directory=E2=80=9D?=
Date: Sat, 08 Jan 2022 18:11:40 +0000
Message-ID: <153774.c1008086461@nixpkgs.nixlore.dev>
In-Reply-To: <153774@nixpkgs.nixlore.dev>
References: <153774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153774#issuecomment-1008086461
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great idea! I think this is the relevant part:
```
[pid    28] creat("/nix/store/5jkq3247rn48ihfwanbrpl4g49mxmzr8-foo-vendor.tar.gz", 0666 <unfinished ...>
[pid    27] <... getdents64 resumed>0x483e20 /* 60 entries */, 32768) = 1896
[pid    27] getdents64(3, 0x483e20 /* 0 entries */, 32768) = 0
[pid    28] <... creat resumed>)        = 3
[pid    27] newfstatat(3, ".cargo",  <unfinished ...>
[pid    28] close(1 <unfinished ...>
[pid    27] <... newfstatat resumed>{st_mode=S_IFDIR|0755, st_size=60, ...}, AT_SYMLINK_NOFOLLOW) = 0
[pid    28] <... close resumed>)        = 0
[pid    27] openat(3, ".cargo", O_RDONLY|O_NOCTTY|O_NONBLOCK|O_NOFOLLOW|O_CLOEXEC <unfinished ...>
[pid    28] dup(3 <unfinished ...>
[pid    27] <... openat resumed>)       = 5
[pid    28] <... dup resumed>)          = 1
[pid    27] newfstatat(5, "",  <unfinished ...>
[pid    28] close(3 <unfinished ...>
[pid    27] <... newfstatat resumed>{st_mode=S_IFDIR|0755, st_size=60, ...}, AT_EMPTY_PATH) = 0
[pid    28] <... close resumed>)        = 0
[pid    27] newfstatat(5, "",  <unfinished ...>
[pid    28] execve("/bin/sh", ["/bin/sh", "-c", "gzip"], 0x7fffffffd190 /* 85 vars */ <unfinished ...>
[pid    27] <... newfstatat resumed>{st_mode=S_IFDIR|0755, st_size=60, ...}, AT_EMPTY_PATH) = 0
[pid    27] fcntl(5, F_GETFL)           = 0x28800 (flags O_RDONLY|O_NONBLOCK|O_LARGEFILE|O_NOFOLLOW)
[pid    27] fcntl(5, F_SETFD, FD_CLOEXEC) = 0
[pid    27] getdents64(5, 0x48c5b0 /* 3 entries */, 32768) = 80
[pid    28] <... execve resumed>)       = -1 ENOENT (No such file or directory)
[pid    27] getdents64(5, 0x48c5b0 /* 0 entries */, 32768) = 0
[pid    27] newfstatat(5, "config",  <unfinished ...>
[pid    28] write(2, "tar (child): ", 13 <unfinished ...>
tar (child): [pid    27] <... newfstatat resumed>{st_mode=S_IFREG|0755, st_size=113, ...}, AT_SYMLINK_NOFOLLOW) = 0
[pid    28] <... write resumed>)        = 13
[pid    27] openat(5, "config", O_RDONLY|O_NOCTTY|O_NONBLOCK|O_NOFOLLOW|O_CLOEXEC <unfinished ...>
[pid    28] write(2, "gzip: Cannot exec", 17 <unfinished ...>
gzip: Cannot exec[pid    27] <... openat resumed>)       = 6
[pid    28] <... write resumed>)        = 17
[pid    27] newfstatat(6, "", {st_mode=S_IFREG|0755, st_size=113, ...}, AT_EMPTY_PATH) = 0
[pid    28] write(2, ": No such file or directory", 27 <unfinished ...>
: No such file or directory[pid    27] read(6,  <unfinished ...>
```
So it’s exec'ing `/bin/sh -c gzip`. That works fine when I run it in my normal terminal. I tried adding `/bin/sh -c gzip` before the `tar` to confirm that that is the issue, then it prints:
```
/nix/store/lwcfw5vyjlzrs35k1hanv21j1q2s5c5w-stdenv-linux/setup: line 1352: /bin/sh: No such file or directory
```
Is `gzip` the issue? Can it actually find `/bin/sh`? I tried adding `/bin/sh -c "echo hi"` and that fails as well. So it’s failing to start `/bin/sh`. What _is_ `/bin/sh` actually? On my system it’s a symbolic link to the relative path `bash`, and `/bin` is a symbolic link to `/usr/bin`.

Does it work if I make it run `/usr/bin/sh` instead of `/bin/sh`?
```
> /nix/store/lwcfw5vyjlzrs35k1hanv21j1q2s5c5w-stdenv-linux/setup: line 1352: /usr/bin/sh: No such file or directory
```
Nope ... is this because of sandboxing? I edited my `/etc/nix/nix.conf`, and sure enough, if I add `sandbox = false` there, then suddenly I _can_ run `/bin/sh`.

So the issue seems to be that `tar` calls `/bin/sh` and that’s not allowed with sandboxing enabled. I’m not sure if this is intended or not, but it looks like that is working well, and there’s a clear way to work around it: instead of running `tar -z`, manually pipe the output through `gzip`. That fixes the issue for me and doesn’t change the output hash. I’ll make a pull request for that. Edit: see #154030.
