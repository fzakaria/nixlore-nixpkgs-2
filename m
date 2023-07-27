From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Thu, 27 Jul 2023 08:59:42 +0000
Message-ID: <244737.c1653194987@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1653194987
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting:

```
diff -r -u system-16[89]-link/etc/systemd 
…
Only in system-169-link/etc/systemd/system: boot.mount.requires
Only in system-168-link/etc/systemd/system: boot.mount.wants
```

Both are a directory with just the zfs import service linked

```
❯ ls -Flas system-16[89]-link/etc/systemd/system/boot.mount.*
system-168-link/etc/systemd/system/boot.mount.wants:
total 91
 9 dr-xr-xr-x  2 root root   3 Jan  1  1970 ./
81 dr-xr-xr-x 76 root root 393 Jan  1  1970 ../
 1 lrwxrwxrwx  1 root root  27 Jan  1  1970 zfs-import-bpool.service -> ../zfs-import-bpool.service

system-169-link/etc/systemd/system/boot.mount.requires:
total 91
 9 dr-xr-xr-x  2 root root   3 Jan  1  1970 ./
81 dr-xr-xr-x 77 root root 394 Jan  1  1970 ../
 1 lrwxrwxrwx  1 root root  27 Jan  1  1970 zfs-import-bpool.service -> ../zfs-import-bpool.service
 ```

So, @someplaceguy it looks like your workaround is basically undoing a change between these revisions (which I haven't yet looked to track down)
