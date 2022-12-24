From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow load libnss tcb module
Date: Sat, 24 Dec 2022 12:52:13 +0000
Message-ID: <207547.c1364525892@nixpkgs.nixlore.dev>
In-Reply-To: <207547@nixpkgs.nixlore.dev>
References: <207547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207547#issuecomment-1364525892
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean setting `$LD_LIBRARY_PATH` on the nscd systemd unit.

Not working:
```
systemctl cat nscd | grep LD_LIBRARY_PATH
Environment="LD_LIBRARY_PATH=/nix/store/s6w6az734vw7n9fzb51a9adr0xfxlhw6-tcb-1.2/lib"
```

```
strace -ff passwd 2>&1 | grep libnss
[pid  5001] openat(AT_FDCWD, "/nix/store/8dvsdby0w84kjc1g14190w15wyycqia1-glibc-2.35-163/lib/libnss_tcb.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/8dvsdby0w84kjc1g14190w15wyycqia1-glibc-2.35-163/lib/libnss_tcb.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)

```
