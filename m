From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow 'pipe' and 'pipe2' SystemCallFilters
Date: Wed, 19 May 2021 17:10:51 +0000
Message-ID: <123649.rc635434034@nixpkgs.nixlore.dev>
In-Reply-To: <123649.rc635203392@nixpkgs.nixlore.dev>
References: <123649@nixpkgs.nixlore.dev> <123649.rc635203392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123649#discussion_r635434034
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -859,7 +859,7 @@ in
>          PrivateMounts = true;
>          # System Call Filtering
>          SystemCallArchitectures = "native";
> -        SystemCallFilter = "~@cpu-emulation @debug @keyring @ipc @mount @obsolete @privileged @setuid";
> +        SystemCallFilter = [ "~@cpu-emulation @debug @keyring @ipc @mount @obsolete @privileged @setuid" "pipe" "pipe2" ];

Current active filters:
```
systemctl show nginx | grep SystemCallFilter
SystemCallFilter=~_sysctl acct add_key adjtimex afs_syscall bdflush bpf break capset chown chown32 chroot clock_adjtime clock_adjtime64 clock_settime clock_settime64 create_module delete_module fanotify_init fanotify_mark fchown fchown32 fchownat finit_module fsconfig fsmount fsopen fspick ftime get_kernel_syms getpmsg gtty idle init_module ioperm iopl ipc kexec_file_load kexec_load keyctl lchown lchown32 lock lookup_dcookie memfd_create modify_ldt mount move_mount mpx mq_getsetattr mq_notify mq_open mq_timedreceive mq_timedreceive_time64 mq_timedsend mq_timedsend_time64 mq_unlink msgctl msgget msgrcv msgsnd nfsservctl open_by_handle_at open_tree pciconfig_iobase pciconfig_read pciconfig_write perf_event_open pidfd_getfd pipe pipe2 pivot_root process_vm_readv process_vm_writev prof profil ptrace putpmsg query_module quotactl reboot request_key rtas security semctl semget semop semtimedop semtimedop_time64 setdomainname setfsuid setfsuid32 setgid setgid32 setgroups setgroups32 sethostname setregid setregid32 setresgid setresgid32 setresuid setresuid32 setreuid setreuid32 settimeofday setuid setuid32 sgetmask shmat shmctl shmdt shmget ssetmask stime stty subpage_prot swapoff swapon sys_debug_setcontext sysfs tuxcall ulimit umount umount2 uselib ustat vhangup vm86 vm86old vserver
```
`pipe` and `pipe2` filtered.
