From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Swap file created by the module not compatible with Linux 5.7
Date: Thu, 02 Jul 2020 04:51:52 +0000
Message-ID: <91986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91986
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I have the following in my `configuration.nix`:

```nix
{pkgs}: {
  boot.kernelPackages = pkgs.linuxPackages_latest;
  swapDevices = [
    {
      device = "/var/swap";
      size = 1024 * 8 * 2; # twice the RAM should leave enough space for hibernation
    }
  ];
}
```

but the service fails with:

```
Jul 02 06:32:27 kaiser swapon[3741]: swapon: /var/swap: swapon failed: Invalid argument
Jul 02 06:32:27 kaiser kernel: swapon: swapfile has holes
Jul 02 06:32:27 kaiser systemd[1]: var-swap.swap: Swap process exited, code=exited, status=255/EXCEPTION
```

Apparently this is because the swapfile is created by `fallocate`:

https://github.com/NixOS/nixpkgs/blob/48704fbd4fc4dc9660ab04f938048b4894ecb140/nixos/modules/config/swap.nix#L197

which kernel does not like.

See the [Arch bug](https://bugs.archlinux.org/task/66921) and the [kernel bug](https://bugzilla.kernel.org/show_bug.cgi?id=207585).

Running nixos-unstable @ 22a81aa5fc15b2d41b12f7160a71cd4a9f3c3fa1.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91986
