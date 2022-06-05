From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: fix PATH for mount script
Date: Sun, 05 Jun 2022 20:31:24 +0000
Message-ID: <175548.c1146878757@nixpkgs.nixlore.dev>
In-Reply-To: <175548@nixpkgs.nixlore.dev>
References: <175548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175548#issuecomment-1146878757
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Slabity Have you tested if this works with the [nixpkgs bcachefs NixOS module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/filesystems/bcachefs.nix#L55-L57) / `initrd` as is?
> 
> essentially, is there anything that needs to be added `boot.initrd.extraUtilsCommands` to make sure booting from `bcachefs` works? https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/filesystems/bcachefs.nix#L55-L57

Unfortunately I do not have my root filesystem on bcachefs so I can't exactly test this on my end. I can only confirm this fixes the inability to mount it in stage-2 to get around the systemd bug. It does not affect mounting devices using the `/dev/disk1:/dev/disk2` device syntax for the root filesystem, or even anything that uses `bcachefs` as the filesystem type, only when the filesystem type is set to `bcachefs.sh`. Right now it doesn't look like it's possible to mount via UUID to begin with.

Since the initrd already has `busybox` installed (which includes the `getopt`, `head`, `tail`, and `mount` commands already), I think the only thing to do is to copy the original script (`.mount.bcachefs.sh-wrapped`) to the path with the original name, like this:

```nix
boot.initrd.extraUtilsCommands = ''
  copy_bin_and_libs ${pkgs.bcachefs-tools}/bin/bcachefs
  cp ${pkgs.bcachefs-tools}/bin/.mount.bcachefs.sh-wrapped "$out/bin/mount.bcachefs.sh"
'';
```

To test this, someone can switch their root filesystem `device` to the UUID and the `fsType` to `bcachefs.sh`, and see if it mounts properly.

If anyone has the ability to test this on a system that uses `bcachefs` as their root filesystem, I'd definitely appreciate it. Otherwise I'll try getting a VM setup later and see if I can run it myself.
