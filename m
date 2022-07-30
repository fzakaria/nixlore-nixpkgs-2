From: "tmnvanderberg" <tmnvanderberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: selector 'glibc-locales' matches no derivations
Date: Sat, 30 Jul 2022 20:57:12 +0000
Message-ID: <183960.c1200292438@nixpkgs.nixlore.dev>
In-Reply-To: <183960@nixpkgs.nixlore.dev>
References: <183960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183960#issuecomment-1200292438
X-GitHub-Login: tmnvanderberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to point at something
```
❯ grep LOCALE_ARCHIVE /run/current-system/bin/switch-to-configuration
    $ENV{LOCALE_ARCHIVE} = "/nix/store/ch13s2s8lndcfgqanr01342x31w02ba7-glibc-locales-2.33-123/lib/locale/locale-archive";
```
The strace:

```
sudo strace nixos-rebuild switch
(some stuff omitted..)
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigprocmask(SIG_BLOCK, [INT TERM CHLD], [], 8) = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [INT TERM CHLD], 8) = 0
rt_sigprocmask(SIG_SETMASK, [INT TERM CHLD], NULL, 8) = 0
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7f358ddc3a10) = 24459
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigaction(SIGINT, {sa_handler=0x446c90, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f358de01c40}, {sa_handler=0x4693d0, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f358de01c40}, 8) = 0
wait4(-1, [{WIFEXITED(s) && WEXITSTATUS(s) == 0}], 0, NULL) = 24459
rt_sigaction(SIGINT, {sa_handler=0x4693d0, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f358de01c40}, {sa_handler=0x446c90, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f358de01c40}, 8) = 0
ioctl(2, TIOCGWINSZ, {ws_row=76, ws_col=167, ws_xpixel=0, ws_ypixel=0}) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=24459, si_uid=0, si_status=0, si_utime=0, si_stime=0} ---
wait4(-1, 0x7ffce1261610, WNOHANG, NULL) = -1 ECHILD (No child processes)
rt_sigreturn({mask=[]})                 = 0
read(255, "\n\n# If we're not just building, "..., 8172) = 592
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigprocmask(SIG_BLOCK, [INT TERM CHLD], [], 8) = 0
lseek(255, -190, SEEK_CUR)              = 17228
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7f358ddc3a10) = 24477
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigaction(SIGINT, {sa_handler=0x446c90, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f358de01c40}, {sa_handler=0x4693d0, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f358de01c40}, 8) = 0
wait4(-1, perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
        LANGUAGE = "",
        LC_ALL = (unset),
        LC_TIME = "en_AT.UTF-8",
        LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to a fallback locale ("en_US.UTF-8").
activating the configuration...
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
        LANGUAGE = "",
        LC_ALL = (unset),
        LC_TIME = "en_AT.UTF-8",
        LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to a fallback locale ("en_US.UTF-8").
setting up /etc...
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
        LANGUAGE = "",
        LC_ALL = (unset),
        LC_TIME = "en_AT.UTF-8",
        LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to a fallback locale ("en_US.UTF-8").
reloading user units for tmn...
error: selector 'glibc-locales' matches no derivations
```
