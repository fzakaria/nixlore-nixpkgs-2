From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Empty list leads to non-existent CapabilityBoundingSet
Date: Sun, 25 Apr 2021 18:16:02 +0000
Message-ID: <120617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120617
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
There is difference between
```
  CapabilityBoundingSet = "";
  CapabilityBoundingSet = [];
```
The first leads to a closed set of capabilities, the second to a open one.

**To Reproduce**
Steps to reproduce the behavior:
1. Set `CapabilityBoundingSet = [];` on a systemd unit
2. Check `systemd-analyze security` for that unit

**Expected behavior**
If the list with one element will configure a closed bounding set, then the list with zero elements should configured a closed bounding set as well.

**Additional context**
Example: OpenDKIM

https://github.com/NixOS/nixpkgs/blob/8059fbf15eac93783fa1e49cf718d1756f4b44fd/nixos/modules/services/mail/opendkim.nix#L137
```
[root@helios:~]# systemd-analyze security opendkim | grep CapabilityBoundingSet
✗ CapabilityBoundingSet=~CAP_SET(UID|GID|PCAP)                Service may change UID/GID identities/capabilities                                  0.3
✗ CapabilityBoundingSet=~CAP_SYS_ADMIN                        Service has administrator privileges                                                0.3
✗ CapabilityBoundingSet=~CAP_SYS_PTRACE                       Service has ptrace() debugging abilities                                            0.3
✗ CapabilityBoundingSet=~CAP_(CHOWN|FSETID|SETFCAP)           Service may change file ownership/access mode/capabilities unrestricted             0.2
✗ CapabilityBoundingSet=~CAP_(DAC_*|FOWNER|IPC_OWNER)         Service may override UNIX file/IPC permission checks                                0.2
✗ CapabilityBoundingSet=~CAP_NET_ADMIN                        Service has network configuration privileges                                        0.2
✓ CapabilityBoundingSet=~CAP_SYS_MODULE                       Service cannot load kernel modules                                                     
✓ CapabilityBoundingSet=~CAP_SYS_RAWIO                        Service has no raw I/O access                                                          
✓ CapabilityBoundingSet=~CAP_SYS_TIME                         Service processes cannot change the system clock                                       
✗ CapabilityBoundingSet=~CAP_AUDIT_*                          Service has audit subsystem access                                                  0.1
✗ CapabilityBoundingSet=~CAP_KILL                             Service may send UNIX signals to arbitrary processes                                0.1
✓ CapabilityBoundingSet=~CAP_MKNOD                            Service cannot create device nodes                                                     
✗ CapabilityBoundingSet=~CAP_NET_(BIND_SERVICE|BROADCAST|RAW) Service has elevated networking privileges                                          0.1
✓ CapabilityBoundingSet=~CAP_SYSLOG                           Service has no access to kernel logging                                                
✗ CapabilityBoundingSet=~CAP_SYS_(NICE|RESOURCE)              Service has privileges to change resource use parameters                            0.1
✗ CapabilityBoundingSet=~CAP_MAC_*                            Service may adjust SMACK MAC                                                        0.1
✗ CapabilityBoundingSet=~CAP_SYS_BOOT                         Service may issue reboot()                                                          0.1
✗ CapabilityBoundingSet=~CAP_LINUX_IMMUTABLE                  Service may mark files immutable                                                    0.1
✗ CapabilityBoundingSet=~CAP_IPC_LOCK                         Service may lock memory into RAM                                                    0.1
✗ CapabilityBoundingSet=~CAP_SYS_CHROOT                       Service may issue chroot()                                                          0.1
✗ CapabilityBoundingSet=~CAP_BLOCK_SUSPEND                    Service may establish wake locks                                                    0.1
✗ CapabilityBoundingSet=~CAP_LEASE                            Service may create file leases                                                      0.1
✗ CapabilityBoundingSet=~CAP_SYS_PACCT                        Service may use acct()                                                              0.1
✗ CapabilityBoundingSet=~CAP_SYS_TTY_CONFIG                   Service may issue vhangup()                                                         0.1
✓ CapabilityBoundingSet=~CAP_WAKE_ALARM                       Service cannot program timers that wake up the system                                  
```
**Notify maintainers**

@tnias (for opendkim, rspamd)
@andir @flokli @Kloenk @Mic92 (for systemd)

**Metadata**
Seen on both release-20.09 and master today.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
# a list of nixos modules affected by the problem
module: systemd rspamd opendkim
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120617
