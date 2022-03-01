From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Tue, 01 Mar 2022 04:26:13 +0000
Message-ID: <104457.c1055002088@nixpkgs.nixlore.dev>
In-Reply-To: <104457@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#issuecomment-1055002088
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the `lei-sigpipe.t` test is stuck. Last couple lines of output is
```
t/init.t ..................... ok    
t/ipc.t ...................... ok    
t/kqnotify.t ................. skipped: KQNotify is only for *BSD systems
t/lei-auto-watch.t ........... skipped: TEST_FLAKY not enabled for t/lei-auto-watch.t
t/lei-convert.t .............. ok    
t/lei-daemon.t ............... ok    
t/lei-export-kw.t ............ ok    
t/lei-externals.t ............ ok     
t/lei-import-http.t .......... ok    
t/lei-import-imap.t .......... ok    
t/lei-import-maildir.t ....... ok    
t/lei-import-nntp.t .......... ok    
t/lei-import.t ............... ok    
t/lei-index.t ................ ok    
t/lei-inspect.t .............. ok   
t/lei-lcat.t ................. ok    
t/lei-p2q.t .................. ok    
t/lei-q-kw.t ................. ok    
t/lei-q-remote-import.t ...... ok    
t/lei-q-save.t ............... 65/? Unable to open directory /build/public-inbox-47ab29704c99b8eab15aec885ce704b25f960023/t/data-gen/lei-q-save.ibx-master/objects/pack
t/lei-q-save.t ............... ok     
t/lei-q-thread.t ............. ok    
t/lei-refresh-mail-sync.t .... ok
```
after that it hangs (for at least ~5 minutes). Process tree is
```
❯ ps --forest -U nixbld1 -F
UID          PID    PPID  C    SZ   RSS PSR STIME TTY          TIME CMD
nixbld1  4109706 4103788  0  1301  4436   7 04:58 ?        00:00:00 bash -e /nix/store/qf3mzpvsmkrw963xchbivcci06078n13-builder.sh
nixbld1  4114047 4109706  0  1253  4368   5 04:58 ?        00:00:00  \_ make SHELL=/nix/store/pbfraw351mksnkp2ni9c4rkc9cpp89iv-bash-5.1-p12/bin/bash VERBOSE=y test
nixbld1  4114065 4114047  0  4301 13700   3 04:58 ?        00:00:00  |   \_ /nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl -MExtUtils::Command::MM -MTest::Harness -e undef *Test::Harness::Switche
nixbld1  4136896 4114065  0 11219 36192   3 04:59 ?        00:00:00  |       \_ t/lei-sigpipe.t
nixbld1  4136986 4136896  0  3609 10720   3 04:59 ?        00:00:00  |           \_ /nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl -w -I/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/lib
nixbld1  4136949 4109706  0 12769 42932   7 04:59 ?        00:00:00  \_ lei-daemon /build/pi-lei-sigpipe-7337-M2yv/lei-daemon/xdg_run/lei/5.seq.sock
nixbld1  4136970 4136949  0 12657 40340   7 04:59 ?        00:00:00      \_ lei/store /build/pi-lei-sigpipe-7337-M2yv/lei-daemon/.local/share
```
`strace`ing the nested perl process gives
```
strace: Process 4136986 attached
restart_syscall(<... resuming interrupted read ...>) = 0
clock_nanosleep(CLOCK_REALTIME, 0, {tv_sec=1, tv_nsec=0}, 0x7fffffff4cd0) = 0
clock_nanosleep(CLOCK_REALTIME, 0, {tv_sec=1, tv_nsec=0}, 0x7fffffff4cd0) = 0
clock_nanosleep(CLOCK_REALTIME, 0, {tv_sec=1, tv_nsec=0}, 0x7fffffff4cd0) = 0
clock_nanosleep(CLOCK_REALTIME, 0, {tv_sec=1, tv_nsec=0}, 0x7fffffff4cd0) = 0
clock_nanosleep(CLOCK_REALTIME, 0, {tv_sec=1, tv_nsec=0}, 0x7fffffff4cd0) = 0
clock_nanosleep(CLOCK_REALTIME, 0, {tv_sec=1, tv_nsec=0}, 0x7fffffff4cd0) = 0
```
repeating the same line every second
