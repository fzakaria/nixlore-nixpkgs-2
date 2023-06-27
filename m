From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd: A volatile `/` (i.e. on a tmpfs) does not work with the systemd initrd and 9p mounts
Date: Tue, 27 Jun 2023 18:42:04 +0000
Message-ID: <240175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240175
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The systemd initrd (or stage1) does not work with a volatile root when there are 9p mounts present. 

A result of this is that VMs built with nixos/qemu-vm do not work when disabling the `diskImage` (and thus running `/` on a tmpfs) and using the systemd initrd.

### Steps To Reproduce

Create a test that sets these options:

```nix
virtualisation.diskImage = null;
boot.initrd.systemd.enable = true;
```

### Expected behavior

The test should work just like the test works in https://github.com/NixOS/nixpkgs/pull/238848

### Notify maintainers

@RaitoBezarius 
@lilyinstarlight who has identified the root cause (an ordering issue where the tmpfs is mounted before the 9p infrastructure is up) and found a hack around this behaviour.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240175
