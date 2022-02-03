From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "sys-kernel-debug.mount" fails when running `nixos-rebuild switch` in a Proxmox LXC
Date: Thu, 03 Feb 2022 00:08:54 +0000
Message-ID: <157918.c1028476020@nixpkgs.nixlore.dev>
In-Reply-To: <157918@nixpkgs.nixlore.dev>
References: <157918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157918#issuecomment-1028476020
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with lx**d** and security.nesting=true it works

```
[root@nixos:~]# systemctl status sys-kernel-debug.mount
● sys-kernel-debug.mount - Kernel Debug File System
     Loaded: loaded (/proc/self/mountinfo; enabled; vendor preset: enabled)
     Active: active (mounted) since Thu 2022-02-03 00:01:45 UTC; 6min ago
      Where: /sys/kernel/debug
       What: debugfs
       Docs: https://www.kernel.org/doc/Documentation/filesystems/debugfs.txt
             https://www.freedesktop.org/wiki/Software/systemd/APIFileSystems

Notice: journal has been rotated since unit was started, output may be incomplete.
```

likely needs seperate image for lxc v1 containers
