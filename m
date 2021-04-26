From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsjail: fix bison link error
Date: Mon, 26 Apr 2021 11:19:12 +0000
Message-ID: <120462.c826754361@nixpkgs.nixlore.dev>
In-Reply-To: <120462@nixpkgs.nixlore.dev>
References: <120462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120462#issuecomment-826754361
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what this is for. The examples throw some errors. Is that expected?

```
[nix-shell:~/.cache/nixpkgs-review/pr-120462]$ nsjail -Mo --chroot / -- /bin/echo "ABC"
[I][2021-04-26T13:16:58+0200] Mode: STANDALONE_ONCE
[I][2021-04-26T13:16:58+0200] Jail parameters: hostname:'NSJAIL', chroot:'/', process:'/bin/echo', bind:[::]:0, max_conns_per_ip:0, time_limit:0, personality:0, daemonize:false, clone_newnet:true, clone_newuser:true, clone_newns:true, clone_newpid:true, clone_newipc:true, clone_newuts:true, clone_newcgroup:true, keep_caps:false, disable_no_new_privs:false, max_cpus:0
[I][2021-04-26T13:16:58+0200] Mount: '/' -> '/' flags:MS_RDONLY|MS_BIND|MS_REC|MS_PRIVATE type:'' options:'' dir:true
[I][2021-04-26T13:16:58+0200] Mount: '/proc' flags:MS_RDONLY type:'proc' options:'' dir:true
[I][2021-04-26T13:16:58+0200] Uid map: inside_uid:1000 outside_uid:1000 count:1 newuidmap:false
[I][2021-04-26T13:16:58+0200] Gid map: inside_gid:100 outside_gid:100 count:1 newgidmap:false
[I][2021-04-26T13:16:58+0200] Executing '/bin/echo' for '[STANDALONE MODE]'
[E][2021-04-26T13:16:58+0200][1] void subproc::subprocNewProc(nsjconf_t*, int, int, int, int, int)():205 execve('/bin/echo') failed: No such file or directory
[F][2021-04-26T13:16:58+0200][1] bool subproc::runChild(nsjconf_t*, int, int, int, int)():448 Launching child process failed
[W][2021-04-26T13:16:58+0200][666308] bool subproc::runChild(nsjconf_t*, int, int, int, int)():478 Received error message from the child process before it has been executed
[E][2021-04-26T13:16:58+0200][666308] int nsjail::standaloneMode(nsjconf_t*)():256 Couldn't launch the child process
```


@NinjaTrappeur have you tested that it actually work?
