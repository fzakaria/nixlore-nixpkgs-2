From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Create necessary Overlayfs directories in Stage 2 mount
Date: Sat, 13 Aug 2022 08:39:11 +0000
Message-ID: <186408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186408
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When mounting an overlayfs in Stage 1, any directories depended on are automatically created. In Stage 2, they are not.

### Steps To Reproduce
The following code mounts correctly in Stage 1. If the line "neededForBoot" is removed, then it tries to mount in Stage 2 and fails. The depends directories are not created in Stage 2.
```
fileSystems."/home" = {
    neededForBoot = true;
    device = "overlay";
    fsType = "overlay";
    options = [
      "lowerdir=/nix/persist/home"
      "upperdir=/.hrw/u"
      "workdir=/.hrw/w"
    ];
    depends = [
      "/nix/persist/home"
      "/.hrw/u"
      "/.hrw/w"
    ];
  };
```

### Expected behavior
If a directory is listed in filesystem."name".depends, and it doesn't exist, then please create it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186408
