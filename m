From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Sat, 25 Dec 2021 15:01:42 +0000
Message-ID: <146795.c1001031233@nixpkgs.nixlore.dev>
In-Reply-To: <146795@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#issuecomment-1001031233
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you please improve and post the output of `systemd-analyze security tetrd`? Here's a base to relax if need be (a few options are already implied by `DynamicUser=`/`RootDirectory=`, but it's more readable and future-proof to repeat them):
> 
> ```nix
> {
>         DeviceAllow = "";
>         LockPersonality = true;
>         MemoryDenyWriteExecute = true;
>         NoNewPrivileges = true;
>         PrivateDevices = true;
>         PrivateMounts = true;
>         PrivateNetwork = mkDefault false;
>         PrivateTmp = true;
>         PrivateUsers = true;
>         ProcSubset = "pid";
>         ProtectClock = true;
>         ProtectControlGroups = true;
>         ProtectHome = true;
>         ProtectHostname = true;
>         ProtectKernelLogs = true;
>         ProtectKernelModules = true;
>         ProtectKernelTunables = true;
>         ProtectProc = "invisible";
>         ProtectSystem = "strict";
>         RemoveIPC = true;
>         RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ]; # tetrd may need  "AF_NETLINK"
>         RestrictNamespaces = true;
>         RestrictRealtime = true;
>         RestrictSUIDSGID = true;
>         SystemCallFilter = [
>           "@system-service" # See its content in `systemd-analyze syscall-filter`,
>                                          # you may remove some included groups
>                                          # by adding group names prefixed by a tilde, eg. `~@privileged`
>         ];
>         SystemCallArchitectures = "native";
> }
> ```

As of the current commit:
```
  NAME                                                        DESCRIPTION                                                                                         EXPOSURE
✗ PrivateNetwork=                                             Service has access to the host's network                                                                 0.5
✓ User=/DynamicUser=                                          Service runs under a transient non-root user identity                                               
✓ CapabilityBoundingSet=~CAP_SET(UID|GID|PCAP)                Service cannot change UID/GID identities/capabilities                                               
✓ CapabilityBoundingSet=~CAP_SYS_ADMIN                        Service has no administrator privileges                                                             
✓ CapabilityBoundingSet=~CAP_SYS_PTRACE                       Service has no ptrace() debugging abilities                                                         
✗ RestrictAddressFamilies=~AF_(INET|INET6)                    Service may allocate Internet sockets                                                                    0.3
✓ RestrictNamespaces=~CLONE_NEWUSER                           Service cannot create user namespaces                                                               
✓ RestrictAddressFamilies=~…                                  Service cannot allocate exotic sockets                                                              
✓ CapabilityBoundingSet=~CAP_(CHOWN|FSETID|SETFCAP)           Service cannot change file ownership/access mode/capabilities                                       
✗ CapabilityBoundingSet=~CAP_(DAC_*|FOWNER|IPC_OWNER)         Service may override UNIX file/IPC permission checks                                                     0.2
✗ CapabilityBoundingSet=~CAP_NET_ADMIN                        Service has network configuration privileges                                                             0.2
✓ CapabilityBoundingSet=~CAP_SYS_MODULE                       Service cannot load kernel modules                                                                  
✓ CapabilityBoundingSet=~CAP_SYS_RAWIO                        Service has no raw I/O access                                                                       
✓ CapabilityBoundingSet=~CAP_SYS_TIME                         Service processes cannot change the system clock                                                    
✗ DeviceAllow=                                                Service has no device ACL                                                                                0.2
✗ IPAddressDeny=                                              Service does not define an IP address allow list                                                         0.2
✓ KeyringMode=                                                Service doesn't share key material with other services                                              
✓ NoNewPrivileges=                                            Service processes cannot acquire new privileges                                                     
✓ NotifyAccess=                                               Service child processes cannot alter service state                                                  
✗ PrivateDevices=                                             Service potentially has access to hardware devices                                                       0.2
✓ PrivateMounts=                                              Service cannot install system mounts                                                                
✓ PrivateTmp=                                                 Service has no access to other software's temporary files                                           
✗ PrivateUsers=                                               Service has access to other users                                                                        0.2
✗ ProtectClock=                                               Service may write to the hardware clock or system clock                                                  0.2
✓ ProtectControlGroups=                                       Service cannot modify the control group file system                                                 
✓ ProtectHome=                                                Service has no access to home directories                                                           
✓ ProtectKernelLogs=                                          Service cannot read from or write to the kernel log ring buffer                                     
✓ ProtectKernelModules=                                       Service cannot load or read kernel modules                                                          
✓ ProtectKernelTunables=                                      Service cannot alter kernel tunables (/proc/sys, …)                                                 
✓ ProtectProc=                                                Service has restricted access to process tree (/proc hidepid=)                                      
✓ ProtectSystem=                                              Service has strict read-only access to the OS file hierarchy                                        
✓ RestrictAddressFamilies=~AF_PACKET                          Service cannot allocate packet sockets                                                              
✓ RestrictSUIDSGID=                                           SUID/SGID file creation by service is restricted                                                    
✓ SystemCallArchitectures=                                    Service may execute system calls only with native ABI                                               
✓ SystemCallFilter=~@clock                                    System call allow list defined for service, and @clock is not included                              
✓ SystemCallFilter=~@debug                                    System call allow list defined for service, and @debug is not included                              
✓ SystemCallFilter=~@module                                   System call allow list defined for service, and @module is not included                             
✓ SystemCallFilter=~@mount                                    System call allow list defined for service, and @mount is not included                              
✓ SystemCallFilter=~@raw-io                                   System call allow list defined for service, and @raw-io is not included                             
✓ SystemCallFilter=~@reboot                                   System call allow list defined for service, and @reboot is not included                             
✓ SystemCallFilter=~@swap                                     System call allow list defined for service, and @swap is not included                               
✗ SystemCallFilter=~@privileged                               System call allow list defined for service, and @privileged is included (e.g. capset is allowed)         0.2
✗ SystemCallFilter=~@resources                                System call allow list defined for service, and @resources is included (e.g. ioprio_set is allowed)      0.2
✗ AmbientCapabilities=                                        Service process receives ambient capabilities                                                            0.1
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
✓ SystemCallFilter=~@cpu-emulation                            System call allow list defined for service, and @cpu-emulation is not included                      
✓ SystemCallFilter=~@obsolete                                 System call allow list defined for service, and @obsolete is not included                           
✗ RestrictAddressFamilies=~AF_NETLINK                         Service may allocate netlink sockets                                                                     0.1
✓ RootDirectory=/RootImage=                                   Service has its own root directory/image                                                            
✓ SupplementaryGroups=                                        Service has no supplementary groups                                                                 
✓ CapabilityBoundingSet=~CAP_MAC_*                            Service cannot adjust SMACK MAC                                                                     
✓ CapabilityBoundingSet=~CAP_SYS_BOOT                         Service cannot issue reboot()                                                                       
✓ Delegate=                                                   Service does not maintain its own delegated control group subtree                                   
✓ LockPersonality=                                            Service cannot change ABI personality                                                               
✓ MemoryDenyWriteExecute=                                     Service cannot create writable executable memory mappings                                           
✓ RemoveIPC=                                                  Service user cannot leave SysV IPC objects around                                                   
✓ RestrictNamespaces=~CLONE_NEWUTS                            Service cannot create hostname namespaces                                                           
✗ UMask=                                                      Files created by service are world-readable by default                                                   0.1
✓ CapabilityBoundingSet=~CAP_LINUX_IMMUTABLE                  Service cannot mark files immutable                                                                 
✓ CapabilityBoundingSet=~CAP_IPC_LOCK                         Service cannot lock memory into RAM                                                                 
✓ CapabilityBoundingSet=~CAP_SYS_CHROOT                       Service cannot issue chroot()                                                                       
✓ ProtectHostname=                                            Service cannot change system host/domainname                                                        
✓ CapabilityBoundingSet=~CAP_BLOCK_SUSPEND                    Service cannot establish wake locks                                                                 
✓ CapabilityBoundingSet=~CAP_LEASE                            Service cannot create file leases                                                                   
✓ CapabilityBoundingSet=~CAP_SYS_PACCT                        Service cannot use acct()                                                                           
✓ CapabilityBoundingSet=~CAP_SYS_TTY_CONFIG                   Service cannot issue vhangup()                                                                      
✓ CapabilityBoundingSet=~CAP_WAKE_ALARM                       Service cannot program timers that wake up the system                                               
✗ RestrictAddressFamilies=~AF_UNIX                            Service may allocate local sockets                                                                       0.1
✗ ProcSubset=                                                 Service has full access to non-process /proc files (/proc subset=)                                       0.1

→ Overall exposure level for tetrd.service: 2.4 OK 🙂
```
