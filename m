From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS EC2 AMI: Support IMDSv2
Date: Wed, 18 Nov 2020 23:04:42 +0000
Message-ID: <104193.rc526481951@nixpkgs.nixlore.dev>
In-Reply-To: <104193.rc526474196@nixpkgs.nixlore.dev>
References: <104193@nixpkgs.nixlore.dev> <104193.rc526474196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104193#discussion_r526481951
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.nix b/nixos/modules/virtualisation/ec2-metadata-fetcher.nix
> @@ -1,23 +1,58 @@
> [...]
> +    echo "(attempt $try/3) getting an EC2 instance metadata service v2 token..."
> +    IMDS_TOKEN=$(get_imds_token) && break
> +    try=$((try + 1))
> +    sleep 1
> +  done
> +
> +  if [ "x$IMDS_TOKEN" == "x" ]; then
> +    echo "failed to fetch an IMDS2v token."

Not sure we should abort. Maybe somebody has made a custom image which doesn't need the metadata service... This is in the post devices phase of bootup, so aborting means aborting the entire boot.

Logging goes to the system's console:
```
Welcome to the new instances experience!
We’re redesigning the EC2 console to make it easier to use. To switch between the old console and the new console, use the New EC2 Experience toggle above the navigation panel. We’ll release updates continuously based on customer feedback.

    EC2

Instances
i-0634d1a4114bb4140

    Get system log

Get system log Info
Review system log for instance i-0634d1a4114bb4140 as of Wed Nov 18 2020 16:35:47 GMT-0500 (EST)

[    0.147639] Cannot get hvm parameter CONSOLE_EVTCHN (18): -22!

[    0.666036] Cannot get hvm parameter CONSOLE_EVTCHN (18): -22!



[1;32m<<< NixOS Stage 1 >>>[0m



loading module xen-blkfront...

loading module xen-netfront...

loading module fuse...

loading module dm_mod...

loading module af_packet...

running udev...

Starting version 246

bringing up network interface eth0...

acquiring IP address via DHCP on eth0...

udhcpc: started, v1.31.1

udhcpc: sending discover

udhcpc: sending select for 172.31.38.31

udhcpc: lease of 172.31.38.31 obtained, lease time 3600

kbd_mode: KDSKBMODE: Inappropriate ioctl for device

%Gstarting device mapper and LVM...

CHANGED: partition=2 start=4096 old: size=4188160 end=4192256 new: size=6287327 end=6291423

waiting for device /dev/disk/by-label/nixos to appear...  WARNING: Device /dev/xvda2 not initialized in udev database even after waiting 10000000 microseconds.

  WARNING: Device /dev/xvda2 not initialized in udev database even after waiting 10000000 microseconds.

.

checking /dev/disk/by-label/nixos...

fsck (busybox 1.31.1)

[fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/disk/by-label/nixos

nixos: clean, 88235/131072 files, 370571/523520 blocks

resizing /dev/disk/by-label/nixos...

nixos: 88235/131072 files (0.1% non-contiguous), 370571/523520 blocks

resize2fs 1.45.5 (07-Jan-2020)

Resizing the filesystem on /dev/disk/by-label/nixos to 785915 (4k) blocks.

The filesystem on /dev/disk/by-label/nixos is now 785915 (4k) blocks long.



mounting /dev/disk/by-label/nixos on /...

(attempt 1/3) getting an EC2 instance metadata service v2 token...

*   Trying 169.254.169.253:80...

  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current

                                 Dload  Upload   Total   Spent    Left  Speed


  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0* Connection timed out after 1001 milliseconds


  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0

* Closing connection 0

curl: (28) Connection timed out after 1001 milliseconds

Warning: Problem : timeout. Will retry in 1 seconds. 3 retries left.

* Hostname 169.254.169.253 was found in DNS cache
```
