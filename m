From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [azure] boot.growPartition + filesystems.*.autoResize did not grow the partition as expected
Date: Mon, 13 Jul 2020 00:45:18 +0000
Message-ID: <93032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93032
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

```
    virtualisation.azureImage.diskSize = 2500;

    fileSystems."/" = {
      fsType = "ext4";
      autoResize = true;
    };
    
    boot = {
      cleanTmpDir = true;
      kernelPackages = pkgs.linuxPackages_latest;
    };
```

Just booted an instance with both options set, I ssh in after a boot and reboot, and check fdisk -- the partition was still the same size as the templated image (not even the initial OS size).


**Notify maintainers**
@colemickens

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93032
