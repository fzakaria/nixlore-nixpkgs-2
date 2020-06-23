From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes immediately after startup
Date: Tue, 23 Jun 2020 11:27:20 +0000
Message-ID: <91349.c648085596@nixpkgs.nixlore.dev>
In-Reply-To: <91349@nixpkgs.nixlore.dev>
References: <91349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91349#issuecomment-648085596
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is another strace that looks slightly different:

~~~
mkdir("/tmp/chrootenvEP5OM0", 0755)     = 0
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7f4daa16e0d0) = 5192
wait4(5192, 
** (process:5192): ERROR **: 11:25:55.219: bind_mount: mount(source, target, NULL, MS_BIND | MS_REC, NULL): No such device
[{WIFSIGNALED(s) && WTERMSIG(s) == SIGTRAP && WCOREDUMP(s)}], 0, NULL) = 5192
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_DUMPED, si_pid=5192, si_uid=1000, si_status=SIGTRAP, si_utime=0, si_stime=0} ---
rmdir("/tmp/chrootenvEP5OM0")           = 0
getpid()                                = 5189
kill(5189, SIGTRAP)                     = 0
--- SIGTRAP {si_signo=SIGTRAP, si_code=SI_USER, si_pid=5189, si_uid=1000} ---
+++ killed by SIGTRAP (core dumped) +++
zsh: trace trap (core dumped)  strace steam
~~~

Note the "no such device" error. That looks interesting?
