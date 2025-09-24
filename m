From: "avsdev-cw" <avsdev-cw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to set up credentials: Protocol error with systemd 254
Date: Wed, 24 Sep 2025 09:09:42 +0000
Message-ID: <258371.c3327344587@nixpkgs.nixlore.dev>
In-Reply-To: <258371@nixpkgs.nixlore.dev>
References: <258371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258371#issuecomment-3327344587
X-GitHub-Login: avsdev-cw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is one of the top results for issues with containers so I'm adding a bump with some of my own details (below). I don't know how specific to versions of systemd/lxc/etc this is. If there is a more appropriate place to put this (lxc/proxmox/systemd) then by all means, copy/paste/link to it.

Using Proxmox v9.0.9 the issue is present and it does seem that the cause revolves around `nested=0|1`.

When `1` there seem to be no issues however when `0` then apparmor issues start occurring:
```
Sep 24 09:41:29 indus kernel: audit: type=1400 audit(1758703289.059:728): apparmor="DENIED" operation="userns_create" class="namespace" profile="lxc-105_</var/lib/lxc>" pid=280918 comm="(sshd)" requested="userns_create" denied="userns_create"
Sep 24 09:41:29 indus kernel: audit: type=1400 audit(1758703289.082:729): apparmor="DENIED" operation="mount" class="mount" info="failed flags match" error=-13 profile="lxc-105_</var/lib/lxc>" name="/run/systemd/namespace-M2yQ67/" pid=280916 comm="(mandos)" fstype="proc" srcname="proc" flags="rw, nosuid, nodev, noexec"
Sep 24 09:41:29 indus kernel: audit: type=1400 audit(1758703289.200:730): apparmor="DENIED" operation="userns_create" class="namespace" profile="lxc-105_</var/lib/lxc>" pid=280923 comm="(sshd)" requested="userns_create" denied="userns_create"
Sep 24 09:41:30 indus kernel: audit: type=1400 audit(1758703290.160:731): apparmor="DENIED" operation="mount" class="mount" info="failed flags match" error=-13 profile="lxc-105_</var/lib/lxc>" name="/run/systemd/namespace-hLQKnf/" pid=281035 comm="(postfix)" fstype="proc" srcname="proc" flags="rw, nosuid, nodev, noexec"
Sep 24 09:41:30 indus kernel: audit: type=1400 audit(1758703290.346:732): apparmor="DENIED" operation="mount" class="mount" info="failed flags match" error=-13 profile="lxc-105_</var/lib/lxc>" name="/dev/shm/" pid=281048 comm="(sd-mkdcreds)" fstype="ramfs" srcname="ramfs" flags="rw, nosuid, nodev, noexec, nosymfollow"
Sep 24 09:41:30 indus kernel: audit: type=1400 audit(1758703290.347:733): apparmor="DENIED" operation="mount" class="mount" info="failed flags match" error=-13 profile="lxc-105_</var/lib/lxc>" name="/dev/shm/" pid=281049 comm="(sd-mkdcreds)" fstype="ramfs" srcname="ramfs" flags="rw, nosuid, nodev, noexec, nosymfollow"
Sep 24 09:41:30 indus kernel: audit: type=1400 audit(1758703290.347:734): apparmor="DENIED" operation="mount" class="mount" info="failed flags match" error=-13 profile="lxc-105_</var/lib/lxc>" name="/dev/shm/" pid=281048 comm="(sd-mkdcreds)" flags="ro, nosuid, nodev, noexec, remount, nosymfollow, bind"
Sep 24 09:41:30 indus kernel: audit: type=1400 audit(1758703290.347:735): apparmor="DENIED" operation="mount" class="mount" info="failed flags match" error=-13 profile="lxc-105_</var/lib/lxc>" name="/dev/shm/" pid=281049 comm="(sd-mkdcreds)" flags="ro, nosuid, nodev, noexec, remount, nosymfollow, bind"
Sep 24 09:41:30 indus kernel: audit: type=1400 audit(1758703290.348:736): apparmor="DENIED" operation="mount" class="mount" info="failed flags match" error=-13 profile="lxc-105_</var/lib/lxc>" name="/dev/shm/" pid=281050 comm="(sd-mkdcreds)" fstype="ramfs" srcname="ramfs" flags="rw, nosuid, nodev, noexec, nosymfollow"
Sep 24 09:41:30 indus kernel: audit: type=1400 audit(1758703290.349:737): apparmor="DENIED" operation="mount" class="mount" info="failed flags match" error=-13 profile="lxc-105_</var/lib/lxc>" name="/dev/shm/" pid=281050 comm="(sd-mkdcreds)" flags="ro, nosuid, nodev, noexec, remount, nosymfollow, bind"
```
This leads to numerous startup issues, particularly with systemd and, more annoyingly, getty services which result in no console for the container (also no journal service so there's no log in the container to show what the container is crashing out on):
```
  UNIT                                     LOAD   ACTIVE SUB       DESCRIPTION
  -.mount                                  loaded active mounted   Root Mount
  dev-full.mount                           loaded active mounted   /dev/full
● dev-mqueue.mount                         loaded failed failed    POSIX Message Queue File System
  dev-null.mount                           loaded active mounted   /dev/null
  dev-ptmx.mount                           loaded active mounted   /dev/ptmx
  dev-random.mount                         loaded active mounted   /dev/random
  dev-tty.mount                            loaded active mounted   /dev/tty
  dev-tty1.mount                           loaded active mounted   /dev/tty1
  dev-tty2.mount                           loaded active mounted   /dev/tty2
  dev-urandom.mount                        loaded active mounted   /dev/urandom
  dev-zero.mount                           loaded active mounted   /dev/zero
  proc-cpuinfo.mount                       loaded active mounted   /proc/cpuinfo
  proc-diskstats.mount                     loaded active mounted   /proc/diskstats
  proc-loadavg.mount                       loaded active mounted   /proc/loadavg
  proc-meminfo.mount                       loaded active mounted   /proc/meminfo
  proc-slabinfo.mount                      loaded active mounted   /proc/slabinfo
  proc-stat.mount                          loaded active mounted   /proc/stat
  proc-swaps.mount                         loaded active mounted   /proc/swaps
  proc-sys-net.mount                       loaded active mounted   /proc/sys/net
  proc-sysrq\x2dtrigger.mount              loaded active mounted   /proc/sysrq-trigger
  proc-uptime.mount                        loaded active mounted   /proc/uptime
● run-lock.mount                           loaded failed failed    Legacy Locks Directory /run/lock
  sys-devices-system-cpu.mount             loaded active mounted   /sys/devices/system/cpu
  sys-devices-virtual-net.mount            loaded active mounted   /sys/devices/virtual/net
  sys-fs-fuse-connections.mount            loaded active mounted   FUSE Control File System
● tmp.mount                                loaded failed failed    Temporary Directory /tmp
  postfix-resolvconf.path                  loaded active waiting   Watch for resolv.conf updates for postfix
  systemd-ask-password-console.path        loaded active waiting   Dispatch Password Requests to Console Directory Watch
  systemd-ask-password-wall.path           loaded active waiting   Forward Password Requests to Wall Directory Watch
  init.scope                               loaded active running   System and Service Manager
  avahi-daemon.service                     loaded active running   Avahi mDNS/DNS-SD Stack
● console-getty.service                    loaded failed failed    Console Getty
● container-getty@1.service                loaded failed failed    Container Getty on /dev/tty1
● container-getty@2.service                loaded failed failed    Container Getty on /dev/tty2
  cron.service                             loaded active running   Regular background program processing daemon
  dbus.service                             loaded active running   D-Bus System Message Bus
  ifupdown-pre.service                     loaded active exited    Helper to synchronize boot up for ifupdown
  mandos.service                           loaded active running   Server of encrypted passwords to Mandos clients
  networking.service                       loaded active exited    Raise network interfaces
  nftables.service                         loaded active exited    nftables
  postfix.service                          loaded active running   Postfix Mail Transport Agent (main/default instance)
  ssh.service                              loaded active running   OpenBSD Secure Shell server
● systemd-journal-flush.service            loaded failed failed    Flush Journal to Persistent Storage
● systemd-journald.service                 loaded failed failed    Journal Service
  systemd-logind.service                   loaded active running   User Login Management
  systemd-modules-load.service             loaded active exited    Load Kernel Modules
● systemd-network-generator.service        loaded failed failed    Generate network units from Kernel command line
● systemd-networkd.service                 loaded failed failed    Network Configuration
  systemd-remount-fs.service               loaded active exited    Remount Root and Kernel File Systems
● systemd-sysctl.service                   loaded failed failed    Apply Kernel Variables
● systemd-tmpfiles-setup-dev-early.service loaded failed failed    Create Static Device Nodes in /dev gracefully
● systemd-tmpfiles-setup-dev.service       loaded failed failed    Create Static Device Nodes in /dev
● systemd-tmpfiles-setup.service           loaded failed failed    Create System Files and Directories
● systemd-udev-load-credentials.service    loaded failed failed    Load udev Rules from Credentials
  systemd-user-sessions.service            loaded active exited    Permit User Sessions
  wtmpdb-update-boot.service               loaded active exited    Write boot and shutdown times into wtmpdb
```
