From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Tue, 13 Oct 2020 19:32:45 +0000
Message-ID: <98316.c707961726@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-707961726
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnome-control-center crash: When clicking through panels. After ~10 clicks, different panels triggering it:
```
Oct 13 19:30:13 nixos gnome-control-center.desktop[1666]: double free or corruption (out)
#0  __GI_raise (sig=sig@entry=6) at ../sysdeps/unix/sysv/linux/raise.c:50
#1  0x00007fc74d659528 in __GI_abort () at abort.c:79
#2  0x00007fc74d6b08a8 in __libc_message (action=action@entry=do_abort, fmt=fmt@entry=0x7fc74d7b97d0 "%s\n") at ../sysdeps/posix/libc_fatal.c:155
#3  0x00007fc74d6b7a0a in malloc_printerr (str=str@entry=0x7fc74d7bbd18 "double free or corruption (out)") at malloc.c:5347
#4  0x00007fc74d6b9828 in _int_free (av=0x7fc74d7f09e0 <main_arena>, p=0x7fc71003cae0, have_lock=<optimized out>) at malloc.c:4314
#5  0x00007fc74d6bc71b in tcache_thread_shutdown () at malloc.c:2964
#6  __malloc_arena_thread_freeres () at arena.c:951
#7  0x00007fc74d6bf84c in __libc_thread_freeres () at thread-freeres.c:38
#8  0x00007fc74d7fded3 in start_thread (arg=<optimized out>) at pthread_create.c:491
#9  0x00007fc74d72ed2f in clone () at ../sysdeps/unix/sysv/linux/x86_64/clone.S:95
```
