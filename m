From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam crashes immediately after startup
Date: Tue, 23 Jun 2020 11:19:00 +0000
Message-ID: <91349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91349
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using a current version of NixOS `master` @ 740fa4dc5b326f98a5e7cc5d0b590e9803287889. I've installed `Steam` and tried to run it, but I get an immediate crash:

~~~
~ $ steam
** (process:23130): ERROR **: 11:16:15.235: bind_mount: mount(source, target, NULL, MS_BIND | MS_REC, NULL): No such device
zsh: trace trap (core dumped)  steam
~~~

The relevant bit of the strace output is:

~~~
mkdir("/tmp/chrootenv1IKXM0", 0755)     = 0
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7fcf9d97d0d0) = 23751
wait4(23751, [{WIFSIGNALED(s) && WTERMSIG(s) == SIGTRAP && WCOREDUMP(s)}], 0, NULL) = 23751
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_DUMPED, si_pid=23751, si_uid=1000, si_status=SIGTRAP, si_utime=0, si_stime=0} ---
rmdir("/tmp/chrootenv1IKXM0")           = 0
getpid()                                = 23749
kill(23749, SIGTRAP)                    = 0
--- SIGTRAP {si_signo=SIGTRAP, si_code=SI_USER, si_pid=23749, si_uid=1000} ---
+++ killed by SIGTRAP (core dumped) +++
~~~

I have installed the 32-bit versions of the OpenGL libraries etc. and I've even had Steam running at some point, but now it's stopped working for no apparent reason. Rebooting the machine didn't help either.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91349
