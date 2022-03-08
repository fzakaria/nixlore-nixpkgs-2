From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: add nbd service and test
Date: Tue, 08 Mar 2022 02:27:46 +0000
Message-ID: <163009.c1061341945@nixpkgs.nixlore.dev>
In-Reply-To: <163009@nixpkgs.nixlore.dev>
References: <163009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163009#issuecomment-1061341945
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service is somewhat hardened now: [1]

The remaining warnings are:

* `✗ PrivateNetwork=                                             Service has access to the host's network`
* `✗ RestrictAddressFamilies=~AF_(INET|INET6)                    Service may allocate Internet sockets`
* `✗ IPAddressDeny=                                              Service does not define an IP address allow list`

I think the above are unavoidable because it's a server.  We could lock down `IPAddressDeny`, but the server should be doing this itself.

* `User=/DynamicUser=                                          Service runs as root user`

I think this is necessary because it will work with real block devices.

* `✗ DeviceAllow=                                                Service has a device ACL with some special devices`

There is a device ACL, but we also have `DevicePolicy=closed` instead of `strict`.  With strict, the server fails to start with `Failed to set up standard input: Operation not permitted`.

* `✗ PrivateDevices=                                             Service potentially has access to hardware devices`

I think this unavoidable.

* `✗ ProtectProc=                                                                    `

The option is set to `noaccess`, so I don't know why this has an ✗.  If I don't set it, there's a warning message, but if I set it, there's no warning like we see above.

* `✗ RootDirectory=/RootImage=                                   Service runs within the host's root directory`

I have not attempted to get the server running in a chroot.  I imagine that would be a deep rabbit hole.

* `✗ SystemCallFilter`

I have not attempted to figure out which syscalls the server needs.

[1]:

```
  NAME                                                        DESCRIPTION                                                                   EXPOSURE
✗ PrivateNetwork=                                             Service has access to the host's network                                           0.5
✗ User=/DynamicUser=                                          Service runs as root user                                                          0.4
✓ CapabilityBoundingSet=~CAP_SET(UID|GID|PCAP)                Service cannot change UID/GID identities/capabilities
✓ CapabilityBoundingSet=~CAP_SYS_ADMIN                        Service has no administrator privileges
✓ CapabilityBoundingSet=~CAP_SYS_PTRACE                       Service has no ptrace() debugging abilities
✗ RestrictAddressFamilies=~AF_(INET|INET6)                    Service may allocate Internet sockets                                              0.3
✓ RestrictNamespaces=~CLONE_NEWUSER                           Service cannot create user namespaces
✓ RestrictAddressFamilies=~…                                  Service cannot allocate exotic sockets
✓ CapabilityBoundingSet=~CAP_(CHOWN|FSETID|SETFCAP)           Service cannot change file ownership/access mode/capabilities
✓ CapabilityBoundingSet=~CAP_(DAC_*|FOWNER|IPC_OWNER)         Service cannot override UNIX file/IPC permission checks
✓ CapabilityBoundingSet=~CAP_NET_ADMIN                        Service has no network configuration privileges
✓ CapabilityBoundingSet=~CAP_SYS_MODULE                       Service cannot load kernel modules
✓ CapabilityBoundingSet=~CAP_SYS_RAWIO                        Service has no raw I/O access
✓ CapabilityBoundingSet=~CAP_SYS_TIME                         Service processes cannot change the system clock
✗ DeviceAllow=                                                Service has a device ACL with some special devices                                 0.1
✗ IPAddressDeny=                                              Service does not define an IP address allow list                                   0.2
✓ KeyringMode=                                                Service doesn't share key material with other services
✓ NoNewPrivileges=                                            Service processes cannot acquire new privileges
✓ NotifyAccess=                                               Service child processes cannot alter service state
✗ PrivateDevices=                                             Service potentially has access to hardware devices                                 0.2
✓ PrivateMounts=                                              Service cannot install system mounts
✓ PrivateTmp=                                                 Service has no access to other software's temporary files
✓ PrivateUsers=                                               Service does not have access to other users
✓ ProtectClock=                                               Service cannot write to the hardware clock or system clock
✓ ProtectControlGroups=                                       Service cannot modify the control group file system
✓ ProtectHome=                                                Service has no access to home directories
✓ ProtectKernelLogs=                                          Service cannot read from or write to the kernel log ring buffer
✓ ProtectKernelModules=                                       Service cannot load or read kernel modules
✓ ProtectKernelTunables=                                      Service cannot alter kernel tunables (/proc/sys, …)
✗ ProtectProc=                                                                                                                                   0.1
✓ ProtectSystem=                                              Service has strict read-only access to the OS file hierarchy
✓ RestrictAddressFamilies=~AF_PACKET                          Service cannot allocate packet sockets
✓ RestrictSUIDSGID=                                           SUID/SGID file creation by service is restricted
✗ SystemCallArchitectures=                                    Service may execute system calls with all ABIs                                     0.2
✗ SystemCallFilter=~@clock                                    Service does not filter system calls                                               0.2
✗ SystemCallFilter=~@debug                                    Service does not filter system calls                                               0.2
✗ SystemCallFilter=~@module                                   Service does not filter system calls                                               0.2
✗ SystemCallFilter=~@mount                                    Service does not filter system calls                                               0.2
✗ SystemCallFilter=~@raw-io                                   Service does not filter system calls                                               0.2
✗ SystemCallFilter=~@reboot                                   Service does not filter system calls                                               0.2
✗ SystemCallFilter=~@swap                                     Service does not filter system calls                                               0.2
✗ SystemCallFilter=~@privileged                               Service does not filter system calls                                               0.2
✗ SystemCallFilter=~@resources                                Service does not filter system calls                                               0.2
✓ AmbientCapabilities=                                        Service process does not receive ambient capabilities
✓ CapabilityBoundingSet=~CAP_AUDIT_*                          Service has no audit subsystem access
✓ CapabilityBoundingSet=~CAP_KILL                             Service cannot send UNIX signals to arbitrary processes
✓ CapabilityBoundingSet=~CAP_MKNOD                            Service cannot create device nodes
✓ CapabilityBoundingSet=~CAP_NET_(BIND_SERVICE|BROADCAST|RAW) Service has no elevated networking privileges
✓ CapabilityBoundingSet=~CAP_SYSLOG                           Service has no access to kernel logging
✓ CapabilityBoundingSet=~CAP_SYS_(NICE|RESOURCE)              Service has no privileges to change resource use parameters
✓ RestrictNamespaces=~CLONE_NEWCGROUP                         Service cannot create cgroup namespaces
✓ RestrictNamespaces=~CLONE_NEWIPC                            Service cannot create IPC namespaces
✓ RestrictNamespaces=~CLONE_NEWNET                            Service cannot create network namespaces
✓ RestrictNamespaces=~CLONE_NEWNS                             Service cannot create file system namespaces
✓ RestrictNamespaces=~CLONE_NEWPID                            Service cannot create process namespaces
✓ RestrictRealtime=                                           Service realtime scheduling access is restricted
✗ SystemCallFilter=~@cpu-emulation                            Service does not filter system calls                                               0.1
✗ SystemCallFilter=~@obsolete                                 Service does not filter system calls                                               0.1
✓ RestrictAddressFamilies=~AF_NETLINK                         Service cannot allocate netlink sockets
✗ RootDirectory=/RootImage=                                   Service runs within the host's root directory                                      0.1
  SupplementaryGroups=                                        Service runs as root, option does not matter
✓ CapabilityBoundingSet=~CAP_MAC_*                            Service cannot adjust SMACK MAC
✓ CapabilityBoundingSet=~CAP_SYS_BOOT                         Service cannot issue reboot()
✓ Delegate=                                                   Service does not maintain its own delegated control group subtree
✓ LockPersonality=                                            Service cannot change ABI personality
✓ MemoryDenyWriteExecute=                                     Service cannot create writable executable memory mappings
  RemoveIPC=                                                  Service runs as root, option does not apply
✓ RestrictNamespaces=~CLONE_NEWUTS                            Service cannot create hostname namespaces
✓ UMask=                                                      Files created by service are accessible only by service's own user by default
✓ CapabilityBoundingSet=~CAP_LINUX_IMMUTABLE                  Service cannot mark files immutable
✓ CapabilityBoundingSet=~CAP_IPC_LOCK                         Service cannot lock memory into RAM
✓ CapabilityBoundingSet=~CAP_SYS_CHROOT                       Service cannot issue chroot()
✓ ProtectHostname=                                            Service cannot change system host/domainname
✓ CapabilityBoundingSet=~CAP_BLOCK_SUSPEND                    Service cannot establish wake locks
✓ CapabilityBoundingSet=~CAP_LEASE                            Service cannot create file leases
✓ CapabilityBoundingSet=~CAP_SYS_PACCT                        Service cannot use acct()
✓ CapabilityBoundingSet=~CAP_SYS_TTY_CONFIG                   Service cannot issue vhangup()
✓ CapabilityBoundingSet=~CAP_WAKE_ALARM                       Service cannot program timers that wake up the system
✓ RestrictAddressFamilies=~AF_UNIX                            Service cannot allocate local sockets
✓ ProcSubset=                                                 Service has no access to non-process /proc files (/proc subset=)

→ Overall exposure level for nbd-server.service: 3.4 OK :-)
```
