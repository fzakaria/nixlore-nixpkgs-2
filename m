From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Delayed failure with minimal config following official docs: /boot/efi: mount(2) system call failed: No space left on device
Date: Sat, 11 Feb 2023 16:06:18 +0000
Message-ID: <214871.c1426810084@nixpkgs.nixlore.dev>
In-Reply-To: <214871@nixpkgs.nixlore.dev>
References: <214871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214871#issuecomment-1426810084
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An infinite water fall of 142839 142834 259:6 / /run/systemd/unit-root/boot/efi rw,relatime master:54 - vfat /dev/nvme1n1p1 rw,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro systemcall errors:

FYI, these are not system call errors, this is just a very long sequence of (successful) read() system calls. It seems that this process is reading from a file (or socket, or pipe, etc) that is outputting a very large sequence of the contents you mentioned.

Part of those contents appear to be somewhat similar to `/proc/mounts`, but it's not actually `/proc/mounts`, it appears to be something else instead.

In this case, the file descriptor corresponding to this "file" is file descriptor number 4 (although this number could be different on different runs).

To figure out which "file" corresponds to that file descriptor, you'd have to repeat what you did with `strace -p` to get the file descriptor again and then do something like this *while the process is still running*:
```
$ ls -l /proc/<pid>/fd
```
... where `<pid>` is the process ID (in your case it was 1801584, but this number will likely be different each time).

This will show you what each open file descriptor corresponds to, in that process.

If it turns out that the file descriptor corresponds to a pipe or a socket, a further step will be needed to figure out what it is connected to.

> This process used to be called nginx, but after another nixos-rebuild switch it transformed into (re-start). It runs for ~1 minute, spewing this error garbage into strace with non-stop 100% CPU kernel load, exists and starts again with a new PID. What do you make of this?

My guess is that you are running into what appears to be a few different problems. It may turn out that they have the same root cause, but I wouldn't be surprised if they are totally separate issues.

Unfortunately I have no idea what's going on yet, so we'll need to do more debugging to figure out what's going on.

> Would that config replicate the efi partition twice across both SSDs?

Yes, but you will also need to add the `fileSystems` part of the configuration, i.e. specifically the `/uefi0`, `/uefi1` and `/boot` mountpoints, otherwise GRUB will install itself to your root filesystem, which is not what you want. Also note that you have to adapt the configuration of these mount points to your specific config, e.g. the "uuid" values will be different in your system.

Also note that with my configuration, you will need to configure your BIOS to boot from the boot entries corresponding to the SSDs, rather than the "NixOS" boot entries (once you activate my configuration, you should be able to delete these NixOS entries if they still exist).
