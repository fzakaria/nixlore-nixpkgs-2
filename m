From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: update hardening settings
Date: Fri, 30 Apr 2021 16:51:11 +0000
Message-ID: <121222.c830224859@nixpkgs.nixlore.dev>
In-Reply-To: <121222@nixpkgs.nixlore.dev>
References: <121222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121222#issuecomment-830224859
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated, the results are shown below:

```
webserver: must succeed: systemd-analyze security nginx
(0.12 seconds)
webserver:   NAME                               DESCRIPTION                        EXPOSURE
✗ PrivateNetwork=                    Service has access to the host's …      0.5
✓ User=/DynamicUser=                 Service runs under a static non-r…
✓ CapabilityBoundingSet=~CAP_SET(UI… Service cannot change UID/GID ide…
✓ CapabilityBoundingSet=~CAP_SYS_AD… Service has no administrator priv…
✓ CapabilityBoundingSet=~CAP_SYS_PT… Service has no ptrace() debugging…
✗ RestrictAddressFamilies=~AF_(INET… Service may allocate Internet soc…      0.3
✓ RestrictNamespaces=~CLONE_NEWUSER  Service cannot create user namesp…
✓ RestrictAddressFamilies=~…         Service cannot allocate exotic so…
✓ CapabilityBoundingSet=~CAP_(CHOWN… Service cannot change file owners…
✓ CapabilityBoundingSet=~CAP_(DAC_*… Service cannot override UNIX file…
✓ CapabilityBoundingSet=~CAP_NET_AD… Service has no network configurat…
✓ CapabilityBoundingSet=~CAP_SYS_MO… Service cannot load kernel modules
✓ CapabilityBoundingSet=~CAP_SYS_RA… Service has no raw I/O access
✓ CapabilityBoundingSet=~CAP_SYS_TI… Service processes cannot change t…
✗ DeviceAllow=                       Service has a device ACL with som…      0.1
✗ IPAddressDeny=                     Service does not define an IP add…      0.2
✓ KeyringMode=                       Service doesn't share key materia…
✓ NoNewPrivileges=                   Service processes cannot acquire …
✓ NotifyAccess=                      Service child processes cannot al…
✓ PrivateDevices=                    Service has no access to hardware…
✓ PrivateMounts=                     Service cannot install system mou…
✓ PrivateTmp=                        Service has no access to other so…
✗ PrivateUsers=                      Service has access to other users       0.2
✓ ProtectClock=                      Service cannot write to the hardw…
✓ ProtectControlGroups=              Service cannot modify the control…
✓ ProtectHome=                       Service has no access to home dir…
✓ ProtectKernelLogs=                 Service cannot read from or write…
✓ ProtectKernelModules=              Service cannot load or read kerne…
✓ ProtectKernelTunables=             Service cannot alter kernel tunab…
✓ ProtectProc=                       Service has restricted access to …
✓ ProtectSystem=                     Service has strict read-only acce…
✓ RestrictAddressFamilies=~AF_PACKET Service cannot allocate packet so…
✓ RestrictSUIDSGID=                  SUID/SGID file creation by servic…
✓ SystemCallArchitectures=           Service may execute system calls …
✓ SystemCallFilter=~@clock           System call deny list defined for…
✓ SystemCallFilter=~@debug           System call deny list defined for…
✓ SystemCallFilter=~@module          System call deny list defined for…
✓ SystemCallFilter=~@mount           System call deny list defined for…
✓ SystemCallFilter=~@raw-io          System call deny list defined for…
✓ SystemCallFilter=~@reboot          System call deny list defined for…
✓ SystemCallFilter=~@swap            System call deny list defined for…
✓ SystemCallFilter=~@privileged      System call deny list defined for…
✗ SystemCallFilter=~@resources       System call deny list defined for…      0.2
✗ AmbientCapabilities=               Service process receives ambient …      0.1
✓ CapabilityBoundingSet=~CAP_AUDIT_* Service has no audit subsystem ac…
✓ CapabilityBoundingSet=~CAP_KILL    Service cannot send UNIX signals …
✓ CapabilityBoundingSet=~CAP_MKNOD   Service cannot create device nodes
✗ CapabilityBoundingSet=~CAP_NET_(B… Service has elevated networking p…      0.1
✓ CapabilityBoundingSet=~CAP_SYSLOG  Service has no access to kernel l…
✗ CapabilityBoundingSet=~CAP_SYS_(N… Service has privileges to change …      0.1
✓ RestrictNamespaces=~CLONE_NEWCGRO… Service cannot create cgroup name…
✓ RestrictNamespaces=~CLONE_NEWIPC   Service cannot create IPC namespa…
✓ RestrictNamespaces=~CLONE_NEWNET   Service cannot create network nam…
✓ RestrictNamespaces=~CLONE_NEWNS    Service cannot create file system…
✓ RestrictNamespaces=~CLONE_NEWPID   Service cannot create process nam…
✓ RestrictRealtime=                  Service realtime scheduling acces…
✓ SystemCallFilter=~@cpu-emulation   System call deny list defined for…
✓ SystemCallFilter=~@obsolete        System call deny list defined for…
✓ RestrictAddressFamilies=~AF_NETLI… Service cannot allocate netlink s…
✗ RootDirectory=/RootImage=          Service runs within the host's ro…      0.1
✓ SupplementaryGroups=               Service has no supplementary grou…
✓ CapabilityBoundingSet=~CAP_MAC_*   Service cannot adjust SMACK MAC
✓ CapabilityBoundingSet=~CAP_SYS_BO… Service cannot issue reboot()
✓ Delegate=                          Service does not maintain its own…
✓ LockPersonality=                   Service cannot change ABI persona…
✓ MemoryDenyWriteExecute=            Service cannot create writable ex…
✓ RemoveIPC=                         Service user cannot leave SysV IP…
✓ RestrictNamespaces=~CLONE_NEWUTS   Service cannot create hostname na…
✗ UMask=                             Files created by service are grou…      0.1
✓ CapabilityBoundingSet=~CAP_LINUX_… Service cannot mark files immutab…
✓ CapabilityBoundingSet=~CAP_IPC_LO… Service cannot lock memory into R…
✓ CapabilityBoundingSet=~CAP_SYS_CH… Service cannot issue chroot()
✓ ProtectHostname=                   Service cannot change system host…
✓ CapabilityBoundingSet=~CAP_BLOCK_… Service cannot establish wake loc…
✓ CapabilityBoundingSet=~CAP_LEASE   Service cannot create file leases
✓ CapabilityBoundingSet=~CAP_SYS_PA… Service cannot use acct()
✓ CapabilityBoundingSet=~CAP_SYS_TT… Service cannot issue vhangup()
✓ CapabilityBoundingSet=~CAP_WAKE_A… Service cannot program timers tha…
✗ RestrictAddressFamilies=~AF_UNIX   Service may allocate local sockets      0.1
✓ ProcSubset=                        Service has no access to non-proc…

→ Overall exposure level for nginx.service: 1.6 OK :-)
```

```
webserver: must succeed: systemctl show nginx
(0.10 seconds)
webserver: Type=simple
Restart=always
NotifyAccess=none
RestartUSec=10s
TimeoutStartUSec=5min
TimeoutStopUSec=1min 30s
TimeoutAbortUSec=1min 30s
TimeoutStartFailureMode=terminate
TimeoutStopFailureMode=terminate
RuntimeMaxUSec=infinity
WatchdogUSec=0
WatchdogTimestampMonotonic=0
RootDirectoryStartOnly=no
RemainAfterExit=no
GuessMainPID=yes
MainPID=1354
ControlPID=0
FileDescriptorStoreMax=0
NFileDescriptorStore=0
StatusErrno=0
Result=success
ReloadResult=exit-code
CleanResult=success
UID=60
GID=60
NRestarts=0
OOMPolicy=stop
ExecMainStartTimestamp=Fri 2021-04-30 16:48:52 UTC
ExecMainStartTimestampMonotonic=34541191
ExecMainExitTimestampMonotonic=0
ExecMainPID=1354
ExecMainCode=0
ExecMainStatus=0
ExecStartPre={ path=/nix/store/29hx2i93p0grp734wdr9fvkxqdacryjf-unit-script-nginx-pre-start/bin/nginx-pre-start ; argv[]=/nix/store/29hx2i93p0grp734wdr9fvkxqdacryjf-unit-script-nginx-pre-start/bin/nginx-pre-start ; ignore_errors=no ; start_time=[n/a] ; stop_time=[n/a] ; pid=0 ; code=(null) ; status=0/0 }
ExecStartPreEx={ path=/nix/store/29hx2i93p0grp734wdr9fvkxqdacryjf-unit-script-nginx-pre-start/bin/nginx-pre-start ; argv[]=/nix/store/29hx2i93p0grp734wdr9fvkxqdacryjf-unit-script-nginx-pre-start/bin/nginx-pre-start ; flags= ; start_time=[n/a] ; stop_time=[n/a] ; pid=0 ; code=(null) ; status=0/0 }
ExecStart={ path=/nix/store/32rw508p3hrkwz6xvnramgvg6b6dbxbi-nginx-1.20.0/bin/nginx ; argv[]=/nix/store/32rw508p3hrkwz6xvnramgvg6b6dbxbi-nginx-1.20.0/bin/nginx -c /etc/nginx/nginx.conf ; ignore_errors=no ; start_time=[n/a] ; stop_time=[n/a] ; pid=0 ; code=(null) ; status=0/0 }
ExecStartEx={ path=/nix/store/32rw508p3hrkwz6xvnramgvg6b6dbxbi-nginx-1.20.0/bin/nginx ; argv[]=/nix/store/32rw508p3hrkwz6xvnramgvg6b6dbxbi-nginx-1.20.0/bin/nginx -c /etc/nginx/nginx.conf ; flags= ; start_time=[n/a] ; stop_time=[n/a] ; pid=0 ; code=(null) ; status=0/0 }
ExecReload={ path=/nix/store/32rw508p3hrkwz6xvnramgvg6b6dbxbi-nginx-1.20.0/bin/nginx ; argv[]=/nix/store/32rw508p3hrkwz6xvnramgvg6b6dbxbi-nginx-1.20.0/bin/nginx -c /etc/nginx/nginx.conf -t ; ignore_errors=no ; start_time=[Fri 2021-04-30 16:49:05 UTC] ; stop_time=[Fri 2021-04-30 16:49:05 UTC] ; pid=1679 ; code=exited ; status=1 }
ExecReload={ path=/nix/store/dyikz835agazxvxm9fj7xqlsz0k34iwj-coreutils-8.32/bin/kill ; argv[]=/nix/store/dyikz835agazxvxm9fj7xqlsz0k34iwj-coreutils-8.32/bin/kill -HUP $MAINPID ; ignore_errors=no ; start_time=[n/a] ; stop_time=[n/a] ; pid=0 ; code=(null) ; status=0/0 }
ExecReloadEx={ path=/nix/store/32rw508p3hrkwz6xvnramgvg6b6dbxbi-nginx-1.20.0/bin/nginx ; argv[]=/nix/store/32rw508p3hrkwz6xvnramgvg6b6dbxbi-nginx-1.20.0/bin/nginx -c /etc/nginx/nginx.conf -t ; flags= ; start_time=[Fri 2021-04-30 16:49:05 UTC] ; stop_time=[Fri 2021-04-30 16:49:05 UTC] ; pid=1679 ; code=exited ; status=1 }
ExecReloadEx={ path=/nix/store/dyikz835agazxvxm9fj7xqlsz0k34iwj-coreutils-8.32/bin/kill ; argv[]=/nix/store/dyikz835agazxvxm9fj7xqlsz0k34iwj-coreutils-8.32/bin/kill -HUP $MAINPID ; flags= ; start_time=[n/a] ; stop_time=[n/a] ; pid=0 ; code=(null) ; status=0/0 }
Slice=system.slice
ControlGroup=/system.slice/nginx.service
MemoryCurrent=3960832
CPUUsageNSec=352060000
EffectiveCPUs=
EffectiveMemoryNodes=
TasksCurrent=2
IPIngressBytes=0
IPIngressPackets=0
IPEgressBytes=0
IPEgressPackets=0
IOReadBytes=0
IOReadOperations=0
IOWriteBytes=0
IOWriteOperations=0
Delegate=no
CPUAccounting=yes
CPUWeight=[not set]
StartupCPUWeight=[not set]
CPUShares=[not set]
StartupCPUShares=[not set]
CPUQuotaPerSecUSec=infinity
CPUQuotaPeriodUSec=infinity
AllowedCPUs=
AllowedMemoryNodes=
IOAccounting=yes
IOWeight=[not set]
StartupIOWeight=[not set]
BlockIOAccounting=yes
BlockIOWeight=[not set]
StartupBlockIOWeight=[not set]
MemoryAccounting=yes
DefaultMemoryLow=0
DefaultMemoryMin=0
MemoryMin=0
MemoryLow=0
MemoryHigh=infinity
MemoryMax=infinity
MemorySwapMax=infinity
MemoryLimit=infinity
DevicePolicy=closed
DeviceAllow=char-rtc r
TasksAccounting=yes
TasksMax=410
IPAccounting=yes
ManagedOOMSwap=auto
ManagedOOMMemoryPressure=auto
ManagedOOMMemoryPressureLimitPercent=0%
Environment=LOCALE_ARCHIVE=/nix/store/7dz31dq4n1r0wqq3r28r7975cql68n8w-glibc-locales-2.32-40/lib/locale/locale-archive PATH=/nix/store/dyikz835agazxvxm9fj7xqlsz0k34iwj-coreutils-8.32/bin:/nix/store/2nx0mmb4k7z9i5ii4fw9jxwm9afh5wyl-findutils-4.7.0/bin:/nix/store/fxy5ficr8paan2yxrh45d9j17ryy2z2y-gnugrep-3.6/bin:/nix/store/9fbkl74hnskvmlkbx2cyy88q04nx12vp-gnused-4.8/bin:/nix/store/piwibdb9y24dqpn91vyfx06ql9zsk8wn-systemd-247.6/bin:/nix/store/dyikz835agazxvxm9fj7xqlsz0k34iwj-coreutils-8.32/sbin:/nix/store/2nx0mmb4k7z9i5ii4fw9jxwm9afh5wyl-findutils-4.7.0/sbin:/nix/store/fxy5ficr8paan2yxrh45d9j17ryy2z2y-gnugrep-3.6/sbin:/nix/store/9fbkl74hnskvmlkbx2cyy88q04nx12vp-gnused-4.8/sbin:/nix/store/piwibdb9y24dqpn91vyfx06ql9zsk8wn-systemd-247.6/sbin TZDIR=/nix/store/qqlfpa7hsgvpaj1nmg2d6qlxdh8s2vsv-tzdata-2020f/share/zoneinfo
UMask=0027
LimitCPU=infinity
LimitCPUSoft=infinity
LimitFSIZE=infinity
LimitFSIZESoft=infinity
LimitDATA=infinity
LimitDATASoft=infinity
LimitSTACK=infinity
LimitSTACKSoft=8388608
LimitCORE=infinity
LimitCORESoft=infinity
LimitRSS=infinity
LimitRSSSoft=infinity
LimitNOFILE=524288
LimitNOFILESoft=1024
LimitAS=infinity
LimitASSoft=infinity
LimitNPROC=1367
LimitNPROCSoft=1367
LimitMEMLOCK=65536
LimitMEMLOCKSoft=65536
LimitLOCKS=infinity
LimitLOCKSSoft=infinity
LimitSIGPENDING=1367
LimitSIGPENDINGSoft=1367
LimitMSGQUEUE=819200
LimitMSGQUEUESoft=819200
LimitNICE=0
LimitNICESoft=0
LimitRTPRIO=0
LimitRTPRIOSoft=0
LimitRTTIME=infinity
LimitRTTIMESoft=infinity
RootHashSignature=
OOMScoreAdjust=0
CoredumpFilter=0x33
Nice=0
IOSchedulingClass=0
IOSchedulingPriority=0
CPUSchedulingPolicy=0
CPUSchedulingPriority=0
CPUAffinity=
CPUAffinityFromNUMA=no
NUMAPolicy=n/a
NUMAMask=
TimerSlackNSec=50000
CPUSchedulingResetOnFork=no
NonBlocking=no
StandardInput=null
StandardInputData=
StandardOutput=journal
StandardError=inherit
TTYReset=no
TTYVHangup=no
TTYVTDisallocate=no
SyslogPriority=30
SyslogLevelPrefix=yes
SyslogLevel=6
SyslogFacility=3
LogLevelMax=-1
LogRateLimitIntervalUSec=0
LogRateLimitBurst=0
SecureBits=0
CapabilityBoundingSet=cap_net_bind_service cap_sys_resource
AmbientCapabilities=cap_net_bind_service cap_sys_resource
User=nginx
Group=nginx
DynamicUser=no
RemoveIPC=yes
MountFlags=
PrivateTmp=yes
PrivateDevices=yes
ProtectClock=yes
ProtectKernelTunables=yes
ProtectKernelModules=yes
ProtectKernelLogs=yes
ProtectControlGroups=yes
PrivateNetwork=no
PrivateUsers=no
PrivateMounts=yes
ProtectHome=yes
ProtectSystem=strict
SameProcessGroup=no
UtmpMode=init
IgnoreSIGPIPE=yes
NoNewPrivileges=yes
SystemCallFilter=~_sysctl acct add_key adjtimex afs_syscall bdflush bpf break capset chown chown32 chroot clock_adjtime clock_adjtime64 clock_settime clock_settime64 create_module delete_module fanotify_init fanotify_mark fchown fchown32 fchownat finit_module fsconfig fsmount fsopen fspick ftime get_kernel_syms getpmsg gtty idle init_module ioperm iopl ipc kexec_file_load kexec_load keyctl lchown lchown32 lock lookup_dcookie memfd_create modify_ldt mount move_mount mpx mq_getsetattr mq_notify mq_open mq_timedreceive mq_timedreceive_time64 mq_timedsend mq_timedsend_time64 mq_unlink msgctl msgget msgrcv msgsnd nfsservctl open_by_handle_at open_tree pciconfig_iobase pciconfig_read pciconfig_write perf_event_open pidfd_getfd pipe pipe2 pivot_root process_vm_readv process_vm_writev prof profil ptrace putpmsg query_module quotactl reboot request_key rtas security semctl semget semop semtimedop semtimedop_time64 setdomainname setfsuid setfsuid32 setgid setgid32 setgroups setgroups32 sethostname setregid setregid32 setresgid setresgid32 setresuid setresuid32 setreuid setreuid32 settimeofday setuid setuid32 sgetmask shmat shmctl shmdt shmget ssetmask stime stty subpage_prot swapoff swapon sys_debug_setcontext sysfs tuxcall ulimit umount umount2 uselib ustat vhangup vm86 vm86old vserver
SystemCallArchitectures=native
SystemCallErrorNumber=2147483646
LockPersonality=yes
RestrictAddressFamilies=AF_INET AF_INET6 AF_UNIX
RuntimeDirectoryPreserve=no
RuntimeDirectoryMode=0750
RuntimeDirectory=nginx
StateDirectoryMode=0755
CacheDirectoryMode=0750
CacheDirectory=nginx
LogsDirectoryMode=0750
LogsDirectory=nginx
ConfigurationDirectoryMode=0755
TimeoutCleanUSec=infinity
MemoryDenyWriteExecute=yes
RestrictRealtime=yes
RestrictSUIDSGID=yes
RestrictNamespaces=yes
MountAPIVFS=no
KeyringMode=private
ProtectProc=invisible
ProcSubset=pid
ProtectHostname=yes
KillMode=control-group
KillSignal=15
RestartKillSignal=15
FinalKillSignal=9
SendSIGKILL=yes
SendSIGHUP=no
WatchdogSignal=6
Id=nginx.service
Names=nginx.service
Requires=sysinit.target -.mount system.slice
WantedBy=nginx-config-reload.service multi-user.target
Conflicts=shutdown.target
Before=multi-user.target shutdown.target
After=sysinit.target systemd-tmpfiles-setup.service systemd-remount-fs.service basic.target systemd-journald.socket -.mount network.target system.slice
RequiresMountsFor=/var/cache/nginx /var/log/nginx /var/tmp /run/nginx /tmp
Description=Nginx Web Server
LoadState=loaded
ActiveState=active
FreezerState=running
SubState=running
FragmentPath=/nix/store/02zybsi1j8p82n2i1d761bgm82kknj2x-unit-nginx.service/nginx.service
UnitFileState=enabled
UnitFilePreset=enabled
StateChangeTimestamp=Fri 2021-04-30 16:49:05 UTC
StateChangeTimestampMonotonic=47657774
InactiveExitTimestamp=Fri 2021-04-30 16:48:52 UTC
InactiveExitTimestampMonotonic=34265504
ActiveEnterTimestamp=Fri 2021-04-30 16:48:52 UTC
ActiveEnterTimestampMonotonic=34541301
ActiveExitTimestamp=Fri 2021-04-30 16:48:52 UTC
ActiveExitTimestampMonotonic=34236584
InactiveEnterTimestamp=Fri 2021-04-30 16:48:52 UTC
InactiveEnterTimestampMonotonic=34252225
CanStart=yes
CanStop=yes
CanReload=yes
CanIsolate=no
CanClean=runtime cache logs
CanFreeze=yes
StopWhenUnneeded=no
RefuseManualStart=no
RefuseManualStop=no
AllowIsolate=no
DefaultDependencies=yes
OnFailureJobMode=replace
IgnoreOnIsolate=no
NeedDaemonReload=no
JobTimeoutUSec=infinity
JobRunningTimeoutUSec=infinity
JobTimeoutAction=none
ConditionResult=yes
AssertResult=yes
ConditionTimestamp=Fri 2021-04-30 16:48:52 UTC
ConditionTimestampMonotonic=34260228
AssertTimestamp=Fri 2021-04-30 16:48:52 UTC
AssertTimestampMonotonic=34260273
Transient=no
Perpetual=no
StartLimitIntervalUSec=1min
StartLimitBurst=5
StartLimitAction=none
FailureAction=none
SuccessAction=none
InvocationID=500eef60b6ab4268842954ff365d3dac
CollectMode=inactive
```
