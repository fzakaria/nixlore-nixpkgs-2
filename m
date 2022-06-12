From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sourcehut: metasrht-api cannot open pgp-privkey
Date: Sun, 12 Jun 2022 17:51:42 +0000
Message-ID: <177423.c1153245975@nixpkgs.nixlore.dev>
In-Reply-To: <177423@nixpkgs.nixlore.dev>
References: <177423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177423#issuecomment-1153245975
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@McSinyx that's because `/var/lib/sourcehut` is not bound into the chroot, this can be checked with:
```
# systemctl cat metasrht | grep -e '^Bind' -e '^StateDirectory='
BindReadOnlyPaths=/nix/store
BindReadOnlyPaths=/etc
BindReadOnlyPaths=/run/booted-system
BindReadOnlyPaths=/run/current-system
BindReadOnlyPaths=/run/systemd
BindReadOnlyPaths=/run/postgresql
BindReadOnlyPaths=/run/redis-sourcehut-metasrht
StateDirectory=sourcehut/metasrht
```
Or directly with:
```
# nsenter -a -t "$(systemctl show --property MainPID --value metasrht)" findmnt
TARGET                               SOURCE                                                                                       FSTYPE     OPTIONS
/                                    tmpfs[/sourcehut/chroots/metasrht]                                                           tmpfs      ro,nosuid,nodev,size=1003180k,mode=755
├─/dev                               tmpfs                                                                                        tmpfs      ro,nosuid,noexec,size=4096k,nr_inodes=1048576,mode=755
│ ├─/dev/pts                         devpts                                                                                       devpts     rw,nosuid,noexec,relatime,gid=3,mode=620,ptmxmode=666
│ ├─/dev/shm                         tmpfs                                                                                        tmpfs      rw,nosuid,nodev,size=2006356k
│ ├─/dev/mqueue                      mqueue                                                                                       mqueue     rw,nosuid,nodev,noexec,relatime
│ └─/dev/hugepages                   hugetlbfs                                                                                    hugetlbfs  rw,nosuid,relatime,pagesize=2M
├─/etc                               rpool/root[/etc]                                                                             zfs        ro,nosuid,relatime,xattr,posixacl
├─/nix/store                         rpool/nix[/store]                                                                            zfs        ro,nosuid,relatime,xattr,posixacl
├─/proc                              proc                                                                                         proc       rw,nosuid,nodev,noexec,relatime,hidepid=invisible,subset=pid
├─/root                              tmpfs[/systemd/inaccessible/dir]                                                             tmpfs      ro,nosuid,nodev,noexec,size=1003180k,mode=755
├─/run                               tmpfs                                                                                        tmpfs      rw,nosuid,relatime
│ ├─/run/booted-system               rpool/nix[/store/s72z4c7akfx8bqjp8r8lc3f36c4b1bm2-nixos-system-mermet-22.05.20211207.dirty]  zfs        ro,nosuid,relatime,xattr,posixacl
│ ├─/run/current-system              rpool/nix[/store/rlijlpvsjp8iz55q6sn3bkf8mpl9bwvh-nixos-system-mermet-22.05.20220505.dirty]  zfs        ro,nosuid,relatime,xattr,posixacl
│ ├─/run/postgresql                  tmpfs[/postgresql]                                                                           tmpfs      ro,nosuid,nodev,size=1003180k,mode=755
│ ├─/run/redis-sourcehut-metasrht    tmpfs[/redis-sourcehut-metasrht]                                                             tmpfs      ro,nosuid,nodev,size=1003180k,mode=755
│ ├─/run/sourcehut/metasrht          tmpfs[/sourcehut/metasrht]                                                                   tmpfs      rw,nosuid,nodev,size=1003180k,mode=755
│ │ └─/run/sourcehut/metasrht/subdir tmpfs[/sourcehut/metasrht/subdir]                                                            tmpfs      rw,nosuid,nodev,size=1003180k,mode=755
│ └─/run/systemd                     tmpfs[/systemd]                                                                              tmpfs      ro,nosuid,nodev,size=1003180k,mode=755
│   └─/run/systemd/incoming          tmpfs[/systemd/propagate/metasrht.service]                                                   tmpfs      ro,nosuid,nodev,size=1003180k,mode=755
├─/sys                               sysfs                                                                                        sysfs      ro,nosuid,nodev,noexec,relatime
│ ├─/sys/kernel/security             securityfs                                                                                   securityfs ro,nosuid,nodev,noexec,relatime
│ ├─/sys/fs/cgroup                   cgroup2                                                                                      cgroup2    ro,nosuid,nodev,noexec,relatime,nsdelegate,memory_recursiveprot
│ ├─/sys/fs/bpf                      none                                                                                         bpf        ro,nosuid,nodev,noexec,relatime,mode=700
│ ├─/sys/fs/pstore                   pstore                                                                                       pstore     ro,nosuid,nodev,noexec,relatime
│ ├─/sys/kernel/config               configfs                                                                                     configfs   ro,nosuid,nodev,noexec,relatime
│ ├─/sys/fs/fuse/connections         fusectl                                                                                      fusectl    ro,nosuid,nodev,noexec,relatime
│ └─/sys/kernel/tracing              sysfs[/kernel/tracing]                                                                       sysfs      ro,nosuid,nodev,noexec,relatime
├─/tmp                               tmpfs[/systemd-private-d4c401d68b5e423abb5b5aeeff4d68aa-metasrht.service-7WgMi5/tmp]         tmpfs      rw,nosuid,nodev,size=2006356k
├─/var/lib/sourcehut/metasrht        rpool/var/sourcehut[/metasrht]                                                               zfs        rw,nosuid,relatime,xattr,posixacl
└─/var/tmp                           rpool/var/tmp[/systemd-private-d4c401d68b5e423abb5b5aeeff4d68aa-metasrht.service-PGfvAG/tmp] zfs        rw,nosuid,relatime,xattr,posixacl
```

So you should be able to workaround that by putting your key inside `/var/lib/sourcehut/metasrht`, and maybe other directories of other services.

But we should rather use `LoadCredential=` or  `LoadCredentialEncrypted=`, and substituting `$CREDENTIALS_DIRECTORY` when generating the config of the service.
