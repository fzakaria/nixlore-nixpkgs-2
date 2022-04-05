From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: Blackmagic Mini Panel hardware support not working
Date: Tue, 05 Apr 2022 19:33:09 +0000
Message-ID: <167389.c1089236507@nixpkgs.nixlore.dev>
In-Reply-To: <167389@nixpkgs.nixlore.dev>
References: <167389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167389#issuecomment-1089236507
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This snippet from `strace` looks relevant (first and last lines):
```
[pid  9536] openat(AT_FDCWD, "/usr/lib64/libDaVinciPanelAPI.so", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid  9535] <... newfstatat resumed>{st_mode=S_IFDIR|0755, st_size=0, ...}, AT_EMPTY_PATH) = 0
[pid  9534] <... umask resumed>)        = 000
[pid  9524] <... msync resumed>)        = -1 ENOMEM (Cannot allocate memory)
[pid  9165] close(98 <unfinished ...>
[pid  8988] stat("/dev/random",  <unfinished ...>
[pid  9536] <... openat resumed>)       = -1 ENOENT (No such file or directory)
```
and `find /nix/store -name libDaVinciPanelAPI.so` does not find anything.

It's bedtime now but I suppose the next step is to locate this library.
