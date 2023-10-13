From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: non-neededForBoot zfs dataset/mounts cause systemd-udev-trigger to stall for 2 mins
Date: Fri, 13 Oct 2023 12:41:33 +0000
Message-ID: <260882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260882
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

So, I finally sat down to figure out why `systemd-udev-trigger` was stalling my boot my 2 minutes on every startup.

I can't say that I fully understand what  happened, but I did "fix" it.

Notes:
* I use systemd-initrd `initrd.systemd.enable  = true;`
* I have my "main" zfs pool `zephpool`, and a secondary one that was originally to be shared with Windows for Steam, `zfsin` (no longer needed due to Proton's awesomeness)

Here's what I did:;

1. disabled this config:
    ```diff
         boot = {
    -      zfs = {
    -        forceImportAll = true;
    -        extraPools = [ "zfsin" ];
    -      };
    +      # zfs = {
    +      #   forceImportAll = true;
    +      #   extraPools = [ "zfsin" ];
    +      # };
    ```
    which was sucessful! I lost my pool, but boot was fast.

2. then tried to re-add it to my `fileSystems`:
    ```diff
    +      "/zfsin" = { fsType = "zfs"; device = "zfsin"; neededForBoot = false; };
    ```
    but this just triggered the original issue again!

3. so finally, mirrored what I have set for my other zfs devices:
    ```diff
    -      "/zfsin" = { fsType = "zfs"; device = "zfsin"; neededForBoot = false; };
    +      "/zfsin" = { fsType = "zfs"; device = "zfsin"; neededForBoot = true; };
    ```

and now everything is back to working nicely. This was rather unexpected, and seems "wrong" to me, so I thought I'd go ahead and file this.

Sadly, now that it works, I'm probably can't really dig into this a whole lot more.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260882
