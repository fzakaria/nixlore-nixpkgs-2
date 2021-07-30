From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python application spends 5s on importing modules: it doesn't attempt to load pyc files
Date: Fri, 30 Jul 2021 06:28:49 +0000
Message-ID: <132023.c889662522@nixpkgs.nixlore.dev>
In-Reply-To: <132023@nixpkgs.nixlore.dev>
References: <132023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132023#issuecomment-889662522
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I executed this via strace, and observed that the program:
* looks for pyc files
* doesn't use the pyc file that exists
* attempts to write a pyc file (which fails, since /nix/store is read-only)

Here's a smaller demo:

```
$ strace python3 -m datetime
[...]
newfstatat(AT_FDCWD, "/nix/store/irfgaf0cnavd1j1g3l3w37ykd7nwp2r4-python3-3.9.5/lib/python3.9/datetime.py", {st_mode=S_IFREG|0444, st_size=89150, ...}, 0) = 0
newfstatat(AT_FDCWD, "/nix/store/irfgaf0cnavd1j1g3l3w37ykd7nwp2r4-python3-3.9.5/lib/python3.9/datetime.py", {st_mode=S_IFREG|0444, st_size=89150, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/irfgaf0cnavd1j1g3l3w37ykd7nwp2r4-python3-3.9.5/lib/python3.9/__pycache__/datetime.cpython-39.pyc", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/irfgaf0cnavd1j1g3l3w37ykd7nwp2r4-python3-3.9.5/lib/python3.9/datetime.py", O_RDONLY|O_CLOEXEC) = 3
[...]

$ ls -lh /nix/store/irfgaf0cnavd1j1g3l3w37ykd7nwp2r4-python3-3.9.5/lib/python3.9/__pycache__/*datetime*
-r--r--r-- 1 root root 56K Jan  1  1970 /nix/store/irfgaf0cnavd1j1g3l3w37ykd7nwp2r4-python3-3.9.5/lib/python3.9/__pycache__/datetime.cpython-39.opt-1.pyc
-r--r--r-- 1 root root 48K Jan  1  1970 /nix/store/irfgaf0cnavd1j1g3l3w37ykd7nwp2r4-python3-3.9.5/lib/python3.9/__pycache__/datetime.cpython-39.opt-2.pyc
```

It looks like Python is unaware of the pyc files in `/nix/store`.
