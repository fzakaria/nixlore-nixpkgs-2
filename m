From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system instability after updating systems
Date: Sun, 13 Dec 2020 15:15:04 +0000
Message-ID: <106791.c744021906@nixpkgs.nixlore.dev>
In-Reply-To: <106791@nixpkgs.nixlore.dev>
References: <106791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106791#issuecomment-744021906
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the coredump I can give to someone if that would help. (Not posting publicly since I have no idea what is in there.) This is the backtrace:
```
#0  0x00007f4ade7ed587 in kill () from /nix/store/1yvpgm763b3hvg8q4fzpzmflr5674x4j-glibc-2.32-10/lib/libc.so.6
#1  0x00005653b108ecdf in crash ()
#2  <signal handler called>
#3  0x00007f4ade96ff70 in main_arena () from /nix/store/1yvpgm763b3hvg8q4fzpzmflr5674x4j-glibc-2.32-10/lib/libc.so.6
#4  0x00007f4adebb33d7 in base_bucket_hash ()
   from /nix/store/19b2j9a2k9plk17rqb92cvr5bkjsb011-systemd-247/lib/systemd/libsystemd-shared-247.so
#5  0x00007f4adebb55ab in _hashmap_remove_value ()
   from /nix/store/19b2j9a2k9plk17rqb92cvr5bkjsb011-systemd-247/lib/systemd/libsystemd-shared-247.so
#6  0x00005653b1108d7d in unit_unwatch_pid ()
#7  0x00005653b10cf549 in manager_invoke_sigchld_event ()
#8  0x00005653b10cf931 in manager_dispatch_sigchld ()
#9  0x00007f4adec5043a in source_dispatch ()
   from /nix/store/19b2j9a2k9plk17rqb92cvr5bkjsb011-systemd-247/lib/systemd/libsystemd-shared-247.so
#10 0x00007f4adec508b1 in sd_event_dispatch ()
   from /nix/store/19b2j9a2k9plk17rqb92cvr5bkjsb011-systemd-247/lib/systemd/libsystemd-shared-247.so
#11 0x00007f4adec50f98 in sd_event_run ()
   from /nix/store/19b2j9a2k9plk17rqb92cvr5bkjsb011-systemd-247/lib/systemd/libsystemd-shared-247.so
#12 0x00005653b10d932a in manager_loop ()
#13 0x00005653b10891dc in main ()
```
