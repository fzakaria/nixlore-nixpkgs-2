From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] util-linux: 2.38.1 -> 2.39, add darwin support
Date: Sun, 04 Jun 2023 19:10:22 +0000
Message-ID: <232713.c1575677983@nixpkgs.nixlore.dev>
In-Reply-To: <232713@nixpkgs.nixlore.dev>
References: <232713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232713#issuecomment-1575677983
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eliasnaur I have a weekly ~canary test job for resholve that runs on macOS and Ubuntu and intentionally uses util-linux to get at both variants of the `script` command. 

The macos job failed this week because the command's missing now. In my case, using `script` from `unixtools` is the right fix for my CI job, but I wanted to go ahead and document how the commands available in the outputs differ in case it helps anyone else or highlights anything that's inadvertently missing.



```
+--------------+-----------------+-------------------+------------------+
|     cmds     | faux_util_linux | darwin_util_linux | linux_util_linux |
+--------------+-----------------+-------------------+------------------+
| addpart      |                 |                   | addpart          |
| agetty       |                 |                   | agetty           |
| blkdiscard   |                 |                   | blkdiscard       |
| blkid        |                 | blkid             | blkid            |
| blkpr        |                 |                   | blkpr            |
| blkzone      |                 |                   | blkzone          |
| blockdev     |                 |                   | blockdev         |
| cal          |                 | cal               | cal              |
| cfdisk       |                 |                   | cfdisk           |
| chcpu        |                 |                   | chcpu            |
| chfn         |                 |                   | chfn             |
| chmem        |                 |                   | chmem            |
| choom        |                 |                   | choom            |
| chrt         |                 |                   | chrt             |
| chsh         |                 |                   | chsh             |
| col          | col             | col               | col              |
| colcrt       |                 | colcrt            | colcrt           |
| colrm        |                 | colrm             | colrm            |
| column       | column          | column            | column           |
| ctrlaltdel   |                 |                   | ctrlaltdel       |
| delpart      |                 |                   | delpart          |
| dmesg        |                 |                   | dmesg            |
| eject        |                 |                   | eject            |
| fadvise      |                 |                   | fadvise          |
| fallocate    |                 |                   | fallocate        |
| fdisk        | fdisk           | fdisk             | fdisk            |
| fincore      |                 |                   | fincore          |
| findfs       |                 | findfs            | findfs           |
| findmnt      |                 |                   | findmnt          |
| flock        |                 | flock             | flock            |
| fsck         | fsck            |                   | fsck             |
| fsck.cramfs  |                 | fsck.cramfs       | fsck.cramfs      |
| fsck.minix   |                 | fsck.minix        | fsck.minix       |
| fsfreeze     |                 |                   | fsfreeze         |
| fstrim       |                 |                   | fstrim           |
| getopt       | getopt          | getopt            | getopt           |
| hardlink     |                 | hardlink          | hardlink         |
| hexdump      | hexdump         | hexdump           | hexdump          |
| hwclock      |                 |                   | hwclock          |
| i386         |                 |                   | i386             |
| ionice       |                 |                   | ionice           |
| ipcmk        |                 |                   | ipcmk            |
| ipcrm        |                 |                   | ipcrm            |
| ipcs         |                 |                   | ipcs             |
| irqtop       |                 |                   | irqtop           |
| isosize      |                 | isosize           | isosize          |
| kill         |                 |                   | kill             |
| last         |                 |                   | last             |
| lastb        |                 |                   | lastb            |
| ldattach     |                 |                   | ldattach         |
| linux32      |                 |                   | linux32          |
| linux64      |                 |                   | linux64          |
| logger       |                 | logger            | logger           |
| login        |                 |                   | login            |
| look         |                 | look              | look             |
| losetup      |                 |                   | losetup          |
| lsblk        |                 |                   | lsblk            |
| lscpu        |                 |                   | lscpu            |
| lsfd         |                 |                   | lsfd             |
| lsipc        |                 |                   | lsipc            |
| lsirq        |                 |                   | lsirq            |
| lslocks      |                 |                   | lslocks          |
| lslogins     |                 |                   | lslogins         |
| lsmem        |                 |                   | lsmem            |
| lsns         |                 |                   | lsns             |
| mcookie      |                 | mcookie           | mcookie          |
| mesg         |                 | mesg              | mesg             |
| mkfs         |                 | mkfs              | mkfs             |
| mkfs.bfs     |                 | mkfs.bfs          | mkfs.bfs         |
| mkfs.cramfs  |                 | mkfs.cramfs       | mkfs.cramfs      |
| mkfs.minix   |                 | mkfs.minix        | mkfs.minix       |
| mkswap       |                 | mkswap            | mkswap           |
| more         |                 |                   | more             |
| mount        | mount           |                   | mount            |
| mountpoint   |                 |                   | mountpoint       |
| namei        |                 | namei             | namei            |
| nologin      |                 | nologin           | nologin          |
| nsenter      |                 |                   | nsenter          |
| partx        |                 |                   | partx            |
| pipesz       |                 |                   | pipesz           |
| pivot_root   |                 |                   | pivot_root       |
| prlimit      |                 |                   | prlimit          |
| readprofile  |                 |                   | readprofile      |
| rename       |                 | rename            | rename           |
| renice       |                 | renice            | renice           |
| resizepart   |                 |                   | resizepart       |
| rev          |                 | rev               | rev              |
| rfkill       |                 |                   | rfkill           |
| rtcwake      |                 |                   | rtcwake          |
| runuser      |                 |                   | runuser          |
| script       | script          |                   | script           |
| scriptlive   |                 |                   | scriptlive       |
| scriptreplay |                 | scriptreplay      | scriptreplay     |
| setarch      |                 |                   | setarch          |
| setpriv      |                 |                   | setpriv          |
| setsid       |                 | setsid            | setsid           |
| setterm      |                 |                   | setterm          |
| sfdisk       |                 | sfdisk            | sfdisk           |
| sulogin      |                 |                   | sulogin          |
| swaplabel    |                 | swaplabel         | swaplabel        |
| swapoff      |                 |                   | swapoff          |
| swapon       |                 |                   | swapon           |
| switch_root  |                 |                   | switch_root      |
| taskset      |                 |                   | taskset          |
| uclampset    |                 |                   | uclampset        |
| ul           |                 | ul                | ul               |
| umount       | umount          |                   | umount           |
| uname26      |                 |                   | uname26          |
| unshare      |                 |                   | unshare          |
| utmpdump     |                 |                   | utmpdump         |
| uuidd        |                 |                   | uuidd            |
| uuidgen      |                 | uuidgen           | uuidgen          |
| uuidparse    |                 | uuidparse         | uuidparse        |
| waitpid      |                 |                   | waitpid          |
| wall         |                 | wall              | wall             |
| wdctl        |                 |                   | wdctl            |
| whereis      | whereis         | whereis           | whereis          |
| wipefs       |                 | wipefs            | wipefs           |
| write        | write           |                   | write            |
| x86_64       |                 |                   | x86_64           |
| zramctl      |                 |                   | zramctl          |
+--------------+-----------------+-------------------+------------------+
```

The first "cmds" column is a distinct union of each /bin dir just to prove to myself that the old macOS alias didn't have any commands that weren't present in util-linux on linux.

The commands that were present on macOS using the alias but not present in true util-linux on macOS are: fsck, mount, script, umount, and write
