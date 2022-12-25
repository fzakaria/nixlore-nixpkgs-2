From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tcb: shadow hardening
Date: Sun, 25 Dec 2022 20:00:07 +0000
Message-ID: <109457.c1364731344@nixpkgs.nixlore.dev>
In-Reply-To: <109457@nixpkgs.nixlore.dev>
References: <109457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109457#issuecomment-1364731344
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test, I have changed to other nss module:
```
shadow:    systemd
```
```
strace -ff passwd 2>&1 | grep libnss
[pid  4189] openat(AT_FDCWD, "/nix/store/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224/lib/libnss_systemd.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224/lib/libnss_systemd.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```

NSCD does not find an existing nss library.
```
ls -lah /nix/store/07ccvqbj89943b0vwcmqzd9la7jfzka0-systemd-252.1/lib | grep libnss_systemd
-r-xr-xr-x  1 root root 434K Jan  1  1970 libnss_systemd.so.2
```

Most likely the problem is not with tcb.
