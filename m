From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-based initrd: missing kernel modules for fs with type "auto"
Date: Mon, 05 Jun 2023 07:03:37 +0000
Message-ID: <225352.c1576161316@nixpkgs.nixlore.dev>
In-Reply-To: <225352@nixpkgs.nixlore.dev>
References: <225352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225352#issuecomment-1576161316
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I constructed this list at some point as the "minimum" set of kernel modules for `systemd` inited to not misbehave:

```
    availableKernelModules = lib.options.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ "dm_verity" "dm_mod" "e1000" "autofs4 " "squashfs" "virtio_net" "virtio_rng" "virtio_pci" "virtio_blk" "virtio_scsi" "virtio_balloon" "virtio_console" "af_packet" "overlay" ];
    };
```

So yeh. we should include `autofs4`. Wanna open a PR?
